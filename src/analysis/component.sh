is_component() {
  local tag="$1"
  printf "%s" "$tag" \
    | grep -o '^\..*$'\
    | head -n 1 \
    | wc -l \
    | xargs
}

get_component_name() {
  local tag="$1"
  printf "%s" "$tag" \
    | tail -c +2 
}

get_component_path() {
  local component_name="$1"
  printf "%s" "$component_name" \
    | sed 's/\./\//g'
}

