is_prop() {
  local tag="$1"
  printf "%s" "$tag" \
    | grep -o '^@.*$' \
    | head -n 1 \
    | wc -l\
    | xargs
}

has_prop_val() {
  local tag="$1"
  printf "%s" "$tag" \
    | grep -o '=' \
    | wc -l \
    | xargs
}

get_prop_name() {
  local prop="$1"
  printf "%b" "$prop" \
    | grep -o '[^@][^=]*' \
    | head -n 1
}

get_prop_val() {
  local prop="$1"

  printf "%b" "$prop" \
    | grep -o '=.*$' \
    | tail -c +2
}

get_prop() {
  local prop="$1"
  local prop_name=$(get_prop_name "$prop")
  local has_value=$(has_prop_val "$prop")
  local prop_value=$(get_prop_val "$prop")

  if [[ $has_value -eq 0 ]]; then
    printf "%s" "$prop_name"
  else
    printf "%s=\"%b\"" "$prop_name" "$prop_value"
  fi
}

