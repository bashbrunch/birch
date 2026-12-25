build_file() {
  local parent_path=$1
  local target_name=$2

  if [[ -z $target_name ]]; then
    target_name="root"
  fi

  create_component_cache \
    "$parent_path" \
    "$target_name"

  for component_name in "${component_cache_order[@]}"; do
    create_build_cache \
      "$parent_path" \
      "$component_name"
  done

  get_build_cache \
    "$parent_path" \
    "$target_name"
}

