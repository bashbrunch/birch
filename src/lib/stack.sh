stack_push() {
  local stack_data="$1"
  local pushed_data="$2"

  printf "%s\n%s" "$pushed_data" "$stack_data"
}

stack_prop() {
  local stack_data="$1"
  local pushed_prop="$2"

  first_line=$(printf "%s" "$stack_data" | head -n 1)
  rest_lines=$(printf "%s" "$stack_data" | tail -n +2)

  printf "%s %s\n%s" "$first_line" "$pushed_prop" "$rest_lines"
}

stack_find() {
  local stack_data="$1"
  local search_data="$2"

  printf "%s" "$stack_data" \
    | grep -o "^$search_data$" \
    | head -n 1 \
    | wc -l \
    | xargs
}

stack_peek() {
  local stack_data="$1"
  local last_item=$(printf "%s" "$stack_data" | head -n 1)

  printf "%s" "$last_item"
}

stack_poll() {
  local stack_data="$1"
  local new_stack=$(printf "%s" "$stack_data" | tail -n +2)

  printf "%s" "$new_stack"
}

