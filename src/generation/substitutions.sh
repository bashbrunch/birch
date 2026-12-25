substitute_value() {
  local data=$1
  local substitution=$2

  local key="${substitution%%=*}"
  local val="${substitution#*=}"

  printf "%b" "${data//\*$key/$val}"
}

substitute_values() {
  local data=$1
  local values="$2   "

  while [ -n "$values" ]; do
    local substitution=${values%% *}
    data=$(substitute_value "$data" "$substitution")
    values=${values#* }
  done

  printf "%b" "$data"
}

