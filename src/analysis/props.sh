is_prop() {
  [[ "${1:0:1}" == "@" ]]
}

get_prop_name() {
  local prop="${1:1}"

  if [[ "$prop" == *=* ]]; then
    printf "%b=\"%b\"" "${prop%%=*}" "${prop#*=}"
  else
    printf "%b" "${prop%%=*}"
  fi
}

