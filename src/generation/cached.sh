component_cache_paths=()
component_cache_contents=()
component_build_cache_paths=()
component_build_cache_contents=()

create_component_cache() {
  local parent_path="$1"
  local component_name="$2"
  local component_path
  local file_path
  local content
  local line
  local next_component
  local i

  component_path="$(get_component_path "$component_name")"
  file_path="$(build_path "$parent_path" "$component_path")"

  for i in "${!component_cache_paths[@]}"; do
    if [[ "${component_cache_paths[$i]}" == "$component_path" ]]; then
      return
    fi
  done

  content=$(< "$file_path")

  component_cache_paths+=("$component_path")
  component_cache_contents+=("$content")

  while IFS= read -r line; do
    if [[ "$line" =~ ^\ *\..* ]]; then
      next_component="$(ltrim "$line")"

      create_component_cache \
        "$parent_path" \
        "$next_component"
    fi
  done <<< "$content"

  component_cache_order+=("$component_path")
}

create_build_cache() {
  local parent_path="$1"
  local component_name="$2"
  local component_path
  local content
  local i

  component_path="$(get_component_path "$component_name")"

  for i in "${!component_build_cache_paths[@]}"; do
    if [[ "${component_build_cache_paths[$i]}" == "$component_path" ]]; then
      return
    fi
  done

  content="$(build_component "$parent_path" "$component_path")"

  component_build_cache_paths+=("$component_path")
  component_build_cache_contents+=("$content")
}

get_component_cache() {
  local parent_path="$1"
  local component_name="$2"
  local component_path
  local file_path
  local i

  component_path="$(get_component_path "$component_name")"

  for i in "${!component_cache_paths[@]}"; do
    if [[ "${component_cache_paths[$i]}" == "$component_path" ]]; then
      printf '%s' "${component_cache_contents[$i]}"
      return
    fi
  done

  file_path="$(build_path "$parent_path" "$component_path")"
  local content
  content=$(< "$file_path")

  component_cache_paths+=("$component_path")
  component_cache_contents+=("$content")

  printf '%s' "$content"
}

get_build_cache() {
  local parent_path="$1"
  local component_name="$2"
  local component_path
  local i

  component_path="$(get_component_path "$component_name")"

  for i in "${!component_build_cache_paths[@]}"; do
    if [[ "${component_build_cache_paths[$i]}" == "$component_path" ]]; then
      printf '%s' "${component_build_cache_contents[$i]}"
      return
    fi
  done

  local content
  content="$(build_component "$parent_path" "$component_path")"

  component_build_cache_paths+=("$component_path")
  component_build_cache_contents+=("$content")

  printf '%s' "$content"
}

