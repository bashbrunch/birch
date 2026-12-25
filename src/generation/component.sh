build_path() {
  local parent_path="$1"
  local component_path="$2"
  local main_path=$(printf \
    "%s/components/%s.rif" \
    "$parent_path" \
    "$component_path"
  )

  local alt_path=$(printf \
    "%s/components/%s/root.rif" \
    "$parent_path" \
    "$component_path"
  )

  if [[ -f "$main_path" ]]; then
    printf "%s" "$main_path"
  elif [[ -f "$alt_path" ]]; then
    printf "%s" "$alt_path"
  fi
}

generate_component() {
  local parent_path="$1"
  local component_name="${2:1}"

  build_component \
    "$parent_path" \
    "$(get_component_path "$component_name")"
}

build_component() {
  local parent_path=$1
  local target_file=$2
  local target_path=$(build_path \
    "$parent_path" \
    "$target_file"
  )

  if [[ -z "$target_path" ]]; then
    return 1
  fi

  local content=$(get_component_cache \
    "$parent_path" \
    "$target_file"
  )

  local indent_level=-2
  local generated=""

  local indnt_ct
  local tag_name
  local tag_type
  local line_data

  local stack=()
  local comp_cache=""

  stack_push() {
    stack+=("$1")
  }

  stack_poll() {
    unset 'stack[$((${#stack[@]} - 1))]'
  }

  stack_peek() {
    local index=$((${#stack[@]} - 1))
    [[ $index -lt 0 ]] && return
    printf "%b" "${stack[$index]}"
  }

  stack_prop() {
    local index=$((${#stack[@]} - 1))
    [[ $index -lt 0 ]] && return
    stack[$index]+=" $1"
  }

  handle_opening() {
    local peeked_tag=$(stack_peek)
    local tag_first_word=$(first_word "$peeked_tag")

    if is_component "$tag_first_word"; then
      return
    fi

    generated+=$(get_starting_tag "$peeked_tag")
  }

  handle_closing() {
    if [[ -n "$comp_cache" ]]; then
      generated+=$comp_cache
      comp_cache=""
    fi

    local cmp_cache
    local peeked_tag=$(stack_peek)
    local tag_first_word=$(first_word "$peeked_tag")

    if is_singular "$tag_first_word"; then
      return
    fi

    if is_component "$tag_first_word"; then
      local cmp_cache=$(get_build_cache \
        "$parent_path" \
        "$tag_first_word"
      )
      
      cmp_cache=$(substitute_values \
        "$cmp_cache" \
        "${peeked_tag#* }"
      )

      generated+="$cmp_cache"
      return
    fi
    
    generated+=$(get_closing_tag "$peeked_tag")
  }

  while IFS= read -r line; do
    if [[ -z "$line" ]]; then
      continue
    fi

    line_data=$(get_line_data "$line")

    indnt_ct=$(get_line 1 "$line_data")
    tag_name=$(get_line 2 "$line_data")
    tag_type=$(get_line 3 "$line_data")
    
    if [[ $tag_type == "prop" ]]; then
      stack_prop "$tag_name"
      continue
    fi

    if [[ $tag_type == "substitution" ]]; then
      stack_prop "$tag_name"
      continue
    fi

    if [[ $indnt_ct -gt $indent_level ]]; then
      handle_opening
    fi

    if [[ $tag_type == "string" ]]; then
      generated+="$tag_name"
      indent_level=$indnt_ct

      stack_push ""
      continue
    fi

    if [[ $indnt_ct -le $indent_level ]]; then
      handle_opening
      handle_closing

      stack_poll
      indent_level=$((indent_level - 2))
    fi

    while [[ $indnt_ct -le $indent_level ]]; do
      handle_closing

      stack_poll
      indent_level=$((indent_level - 2))
    done

    stack_push "$tag_name"
    indent_level=$indnt_ct
  done <<< "$content"

  handle_opening
  handle_closing

  stack_poll

  while [[ ${#stack[@]} -gt 0 ]]; do
    handle_closing
    stack_poll
  done
  
  printf "%s\n" "$generated"
}

