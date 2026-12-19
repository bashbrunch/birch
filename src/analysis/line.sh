get_indent_count() {
  local indent="${1%%[! ]*}"
  printf "%d" "${#indent}"
}

get_line_data() {
  local line="$1"
  local indent_count=$(get_indent_count "$line")
  local tag_name=$(ltrim "$line")
  local tag_type="normal"

  if is_component "$tag_name"; then
    tag_name=$(get_component_name "$tag_name")
    tag_type="component"
  fi

  if is_singular "$tag_name"; then
    tag_name=$(get_singular_name "$tag_name")
    tag_type="singular"
  fi

  if is_string "$tag_name"; then
    tag_name=$(get_string_name "$tag_name")
    tag_type="string"
  fi

  if is_prop "$tag_name"; then
    tag_name=$(get_prop "$tag_name")
    tag_type="prop"
  fi

  if is_subs "$tag_name"; then
    tag_name=$(get_subs "$tag_name")
    tag_type="substitution"
  fi

  printf "%d\n%s\n%s\n" \
    "$indent_count" \
    "$tag_name" \
    "$tag_type"
}

