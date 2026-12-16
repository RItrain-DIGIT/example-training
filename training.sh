#!/usr/bin/env bash
set -eu

if [[ $# -ne 1 || ( ${1:-} != serve && ${1:-} != build ) ]]; then
  printf 'Usage: %s {serve|build}\n' "$0" >&2
  exit 1
fi

training_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)
exec bash "$training_dir/training-builder/utils/$1.sh" "$training_dir"
