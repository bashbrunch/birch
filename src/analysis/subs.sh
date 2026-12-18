is_subs() {
  local tag="$1"
  printf "%s" "$tag" \
    | grep -o '^\*.*$' \
    | head -n 1 \
    | wc -l\
    | xargs
}

get_subs_name() {
  local subs="$1"
  printf "%s" "$subs" \
    | grep -o '[^\*][^=]*' \
    | head -n 1
}

get_subs_val() {
  local subs="$1"

  printf "%s" "$subs" \
    | grep -o '=.*' \
    | tail -c +2
}

get_subs() {
  local subs="$1"
  local subs_name=$(get_subs_name "$subs")
  local subs_value=$(get_subs_val "$subs")

  printf "%s %s" "$subs_name" "$subs_value"
}

