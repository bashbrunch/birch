is_component() {
  [[ "${1:0:1}" == "." ]]
}

get_component_name() {
  printf "%b" "$1"
}

get_component_path() {
  local component_name="$1"
  printf "%b" "${component_name//.//}"
}

