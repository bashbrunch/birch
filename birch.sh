#!/bin/bash

birch_root=$BIRCH_ROOT

source "$birch_root/src/init.sh"

current_dir=$(pwd)
build_path="${current_dir}/build"

rm -rf "$build_path"
mkdir -p "$build_path"

cp -r \
  "$current_dir/static/." \
  "$build_path/"

start_time=$(date +%s%N)

build_file "$current_dir" > "$build_path/index.html"

end_time=$(date +%s%N)
duration=$(( (end_time - start_time) / 1000000 ))

output_path="${build_path#$current_dir/}/"

printf "Build complete.\n"
printf "Build time: %d ms\n" "$duration"
printf "Output: %s\n" "$output_path"

