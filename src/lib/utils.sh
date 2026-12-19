get_line() {
  local data="$2"
  local line_no="$1"

  for ((i=0; i<line_no; i++)); do
    [[ "$data" == *$'\n'* ]] || return 1
    data="${data#*$'\n'}"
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

