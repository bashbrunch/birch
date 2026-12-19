build_path() {
  local parent_path="$1"
  local component_path="$2"

  printf "%s/components/%s.rif" \
    "$parent_path" \
    "$component_path"
}

generate_component() {
  local parent_path="$1"
  local component_name="${2:1}"

  build_file \
    "$parent_path" \
    "$(get_component_path "$component_name")"
}

build_file() {
  local parent_path=$1
  local target_file=$2
  local target_path=$(build_path \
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

  while IFS= read -r line; do
    if [[ -z "$line" ]]; then
      continue
    fi

    line_data=$(get_line_data "$line")

    indnt_ct=$(get_line 1 "$line_data")
    tag_name=$(get_line 2 "$line_data")
    tag_type=$(get_line 3 "$line_data")
    
    if [[ $tag_type == "prop" ]]; then
      stack=$(stack_prop "$stack" "$tag_name")
      continue
    fi

    if [[ $tag_type == "substitution" ]]; then
      generated=$(substitute_value "$generated" "$tag_name")
      continue
    fi

    if [[ $indnt_ct -gt $indent_level ]]; then
      starting_tag=$(stack_peek "$stack")
      generated+=$(get_starting_tag "$starting_tag")
    fi

    if [[ $tag_type == "component" ]]; then
      generated+=$(generate_component \
        "$parent_path" \
        "$tag_name"
      )

      stack=$(stack_push "$stack" "")
      indent_level=$indnt_ct
      continue
    fi

    if [[ $tag_type == "string" ]]; then
      generated+="$tag_name"
      stack=$(stack_push "$stack" "")
      indent_level=$indnt_ct
      continue
    fi

    if [[ $indnt_ct -le $indent_level ]]; then
      peeked_tag=$(stack_peek "$stack")
      tag_first_word=$(first_word "$peeked_tag")
      stack=$(stack_poll "$stack")
      generated+=$(get_starting_tag "$peeked_tag")

      if is_singular "$tag_first_word"; then
        generated+=$(get_closing_tag "$peeked_tag")
      fi

      indent_level=$((indent_level - 2))
    fi

    while [[ $indnt_ct -le $indent_level ]]; do
      closing_tag=$(stack_peek "$stack")
      stack=$(stack_poll "$stack")
      generated+=$(get_closing_tag "$closing_tag")
      indent_level=$((indent_level - 2))
    done

    stack=$(stack_push "$stack" "$tag_name")
    indent_level=$indnt_ct
  done < "$target_path"

  peeked_tag=$(stack_peek "$stack")
  tag_first_word=$(first_word "$peeked_tag")
  stack=$(stack_poll "$stack")
  generated+=$(get_starting_tag "$peeked_tag")

  if is_singular "$tag_first_word"; then
    generated+=$(get_closing_tag "$peeked_tag")
  fi

  indent_level=$((indent_level - 2))

  while [[ -n "$stack" ]]; do
    closing_tag=$(stack_peek "$stack")
    stack=$(stack_poll "$stack")
    generated+=$(get_closing_tag "$closing_tag")
  done
  
  printf "%s\n" "$generated"
}

