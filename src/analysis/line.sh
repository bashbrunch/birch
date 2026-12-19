get_indent_count() {
  local indent="${1%%[! ]*}"
  printf "%d" "${#indent}"
}

get_tag_type() {
  local line=$(ltrim "$1")
  local tag_type="normal"

  if is_component "$line"; then
    tag_type="component"
  fi

  if is_singular "$line"; then
    tag_type="singular"
  fi

  if is_string "$line"; then
    tag_type="string"
  fi

  if is_prop "$line"; then
    tag_type="prop"
  fi

  if is_subs "$line"; then
    tag_type="substitution"
  fi

  printf "%s" "$tag_type"
}

get_tag_name() {
  local line=$(ltrim "$1")
  local tag_type=$2
  local tag_name="$line"

  case "$tag_type" in
    "component")
      tag_name=$(get_component_name "$line")
      ;;
    "singular")
      tag_name=$(get_singular_name "$line")
      ;;
    "string")
      tag_name=$(get_string_name "$line")
      ;;
    "prop")
      tag_name=$(get_prop_name "$line")
      ;;
    "substitution")
      tag_name=$(get_subs_name "$line")
      ;;
    *)
      tag_name="$line"
      ;;
  esac

  printf "%b" "$tag_name"
}

get_line_data() {
  local line="$1"
  local indent_count=$(get_indent_count "$line")
  local tag_type=$(get_tag_type "$line")
  local tag_name=$(get_tag_name "$line" "$tag_type")

  printf "%d\n%b\n%s\n" \
    "$indent_count" \
    "$tag_name" \
    "$tag_type"
}

