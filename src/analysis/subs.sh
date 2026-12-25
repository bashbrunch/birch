is_subs() {
  [[ "${1:0:1}" == "*" ]]
}

get_subs_name() {
  printf "%b" "${1:1}"
}

