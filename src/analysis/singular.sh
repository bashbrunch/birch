singular_list=(
  area
  base
  br
  col
  embed
  hr
  img
  input
  link
  meta
  param 
  source
  track
  wbr
)

is_singular() {
  local tag_name="$1"
  
  for singular in "${singular_list[@]}"; do
    if [[ "$tag_name" == "$singular" ]]; then
      return 0
    fi
  done

  return 1
}

get_singular_name() {
  printf "%b" "$1"
}

