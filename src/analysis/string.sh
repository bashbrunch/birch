is_string() {
  local tag="$1"
  printf "%s" "$tag" \
    | grep -o '^#.*$'\
    | head -n 1 \
    | wc -l\
    | xargs
}

get_string_name() {
  local tag="$1"
  printf "%s" "$tag" \
    | tail -c +2 
}

