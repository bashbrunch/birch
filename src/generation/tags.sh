get_starting_tag() {
  local content="$1"

  if [[ -z "$content" ]]; then
    return
  fi

  printf "<%s>" "$content"
}

get_closing_tag() {
  local content="$1"
  local tag_name=$(first_word "$content")

  if [[ -z "$tag_name" ]]; then
    return
  fi

  printf "</%s>" "$tag_name"
}

