#!/bin/sh
# Download test-only dependencies once. Keep them outside the project.
set -eu
: "${NEBULA_PLUGINS:?Set NEBULA_PLUGINS to a test dependency directory}"
mkdir -p "$NEBULA_PLUGINS"
while read -r repo revision; do
  path="$NEBULA_PLUGINS/${repo##*/}"
  if [ ! -d "$path" ]; then
    git init -q "$path"
    git -C "$path" fetch -q --depth=1 "https://github.com/$repo.git" "$revision"
    git -C "$path" checkout -q --detach FETCH_HEAD
  fi
  test "$(git -C "$path" rev-parse HEAD)" = "$revision"
done < tests/ecosystem.lock
for theme in omega rosette; do
  echo "Testing $theme with pinned plugins"
  nvim --headless -u NONE -n -i NONE -l "tests/$theme/ecosystem.lua"
  nvim --headless -u NONE -n -i NONE -l tests/plugins.lua "$theme"
done
python3 tests/plugin_ui.py
