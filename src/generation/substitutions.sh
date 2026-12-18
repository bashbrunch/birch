substitute_value() {
  local data=$1
  local substitution=$2

  local key=$(printf "%s" "$substitution" | grep -o '^[^ ]*' | head -n 1)
  local val=$(printf "%s" "$substitution" | grep -o ' .*$' | tail -c +2)

  printf "%s" "$data" | sed "s/\*$key/$val/g"
}

