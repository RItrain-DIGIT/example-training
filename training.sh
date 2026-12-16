#!/usr/bin/env bash
set -eu

command=${1:-}

if [[ $# -ne 1 || ( $command != serve && $command != build ) ]]; then
  printf 'Usage: %s {serve|build}\n' "$0" >&2
  exit 1
fi

repo_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
"$repo_dir/training-builder/utils/$command.sh" "$repo_dir/content"

if [ "$command" == "build" ]; then
  rm -rf ./dist
  mv ./training-builder/dist ./dist
fi
