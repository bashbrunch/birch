get_line() {
  line_no=$1
  data=$2

  printf "%b" "$data" \
    | head -n $line_no \
    | tail -n 1
}

first_word() {
  local line="$1"

  printf "%b" "$line" \
    | grep -o '^[^ ]*'
}

ltrim() {
  local line=$(cat)
  printf "%b" "$line" | grep -o '[^ ].*$'
}

