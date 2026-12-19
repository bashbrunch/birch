get_line() {
  local data="$2"
  local line_no=$1

  while [[ $line_no -gt 1 ]]; do
    data="${data#*$'\n'}"
    line_no=$((line_no - 1))
  done

  printf '%b' "${data%%$'\n'*}"
}

first_word() {
  printf "%b" "${1%% *}"
}

ltrim() {
  local line=$1
  printf "%s" "${line#"${line%%[! ]*}"}"
}

