#!/usr/bin/env bash
# Supply the palette and variant labels. Press a key to finish.
trap 'printf "\e[0m\e[?25h"' EXIT
printf '\e[?25l\n  \e[1;36m%s\e[0m  /  %s\n\n' "$1" "$2"
printf '  \e[32m❯\e[0m git status --short\n'
printf '   \e[33mM\e[0m  src/orbit.lua\n  \e[32mA \e[0m  tests/sky.lua\n  \e[31m??\e[0m  notes.md\n\n'
printf '  \e[32m❯\e[0m printf "%%s\\n" \e[35m"$TARGET"\e[0m\n  \e[34mM17\e[0m  Omega Nebula\n\n'
for i in 40 100; do printf '  '; for j in {0..7}; do printf '\e[%dm      \e[0m' "$((i+j))"; done; printf '\n'; done
read -rsn1 || true
