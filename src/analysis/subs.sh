is_subs() {
  [[ "${1:0:1}" == "*" ]]
}

get_subs_name() {
  local subs="${1:1}"
  printf "%b %b" "${subs%%=*}" "${subs#*=}"
}

