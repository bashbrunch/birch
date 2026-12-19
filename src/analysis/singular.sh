is_singular() {
  [[ "${1:0:1}" == "@" ]]
}

get_singular_name() {
  printf "%b" "${1:1}"
}

