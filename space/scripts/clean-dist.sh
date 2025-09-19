#! /usr/bin/env sh

clean_dist() {
  local dist_folder=$1
  local git_project_folder="$(git rev-parse --show-toplevel)"
  local dist_path="$(realpath "$dist_folder")"
  local git_project_path="$(realpath "$git_project_folder")"
  if [[ "$dist_path" == "$git_project_path/"* ]]; then
    rm -r $dist_path
    mkdir -p $dist_path
    touch $dist_path/.gitkeep
    echo "Cleaned $dist_path"
  else
    echo "Not Cleaning $dist_path"
  fi
}

clean_dist $1
