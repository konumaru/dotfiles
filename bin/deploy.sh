#!/usr/bin/env bash
set -euo pipefail

deploy_link() {
  local source="$1"
  local target="$2"
  local nested
  local entry

  if [[ -d "$target" && ! -L "$target" ]]; then
    if [[ ! -d "$source" ]]; then
      printf 'Cannot replace directory with file: %s\n' "$target" >&2
      return 1
    fi

    # Remove only the misplaced link created by an earlier ln -sfn deploy.
    nested="$target/$(basename "$source")"
    if [[ -L "$nested" && "$(readlink "$nested")" == "$source" ]]; then
      rm -- "$nested"
    fi

    for entry in "$source"/*; do
      deploy_link "$entry" "$target/$(basename "$entry")"
    done
  else
    ln -sfnv "$source" "$target"
  fi
}

shopt -s dotglob nullglob
target_home="$1"
shift
for source in "$@"; do
  if [[ "$source" == */.config/* ]]; then
    target="$target_home/.config/$(basename "$source")"
  else
    target="$target_home/$(basename "$source")"
  fi
  deploy_link "$source" "$target"
done
