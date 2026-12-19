is_string() {
  [[ "${1:0:1}" == "#" ]]
}

get_string_name() {
  printf "%b" "${1:1}"
}

