get_indent_count() {
  local line="$1"

  indent_count=$(printf '%s' "$line" | grep -oE '^\ *' | wc -c)
  indent_count=$((indent_count - 1))

  if [[ $indent_count -lt 0 ]]; then
    indent_count=0
  fi

  printf "%d" "$indent_count"
}

get_line_data() {
  local line="$1"
  local indent_count=$(get_indent_count "$line")
  local tag_name=$(printf "%b" "$line" | ltrim)
  local tag_type="normal"

  local component=$(is_component "$tag_name")
  local singular=$(is_singular "$tag_name")
  local stringed=$(is_string "$tag_name")
  local propped=$(is_prop "$tag_name")
  local subsed=$(is_subs "$tag_name")

  if [[ $component -eq 1 ]]; then
    tag_name=$(get_component_name "$tag_name")
    tag_type="component"
  fi

  if [[ $singular -eq 1 ]]; then
    tag_name=$(get_singular_name "$tag_name")
    tag_type="singular"
  fi

  if [[ $stringed -eq 1 ]]; then
    tag_name=$(get_string_name "$tag_name")
    tag_type="string"
  fi

  if [[ $propped -eq 1 ]]; then
    tag_name=$(get_prop "$tag_name")
    tag_type="prop"
  fi

  if [[ $subsed -eq 1 ]]; then
    tag_name=$(get_subs "$tag_name")
    tag_type="substitution"
  fi

  printf "%d\n%s\n%s" \
    "$indent_count" \
    "$tag_name" \
    "$tag_type"
}

