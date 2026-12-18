#!/bin/bash

birch_root=$BIRCH_ROOT

source "$birch_root/src/init.sh"

current_dir=$(pwd)
build_path="${current_dir}/build"

rm -rf "$build_path"
mkdir -p "$build_path"

cp -r \
  "$current_dir/static/" \
  "$build_path/"

build_file \
  "$current_dir" \
  "root" > "$build_path/index.html"

