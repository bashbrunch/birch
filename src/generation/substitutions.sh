substitute_value() {
  local data=$1
  local substitution=$2

  local key="${substitution%% *}"
  local val="${substitution#* }"

  printf "%s" "${data//\*$key/$val}"
}

