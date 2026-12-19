is_component() {
  [[ "${1:0:1}" == "." ]]
}

get_component_name() {
  local tag="$1"
  printf "%b" "${tag:1}"
}

get_component_path() {
  local component_name="$1"
  printf "%b" "${component_name//./\/}"
}

