#!/usr/bin/env bash
# Run in a dedicated Xvfb session with GVim, xdotool and ImageMagick.
set -euo pipefail
output=${1:-captures}
export GDK_BACKEND=x11 GDK_SCALE=1 GDK_DPI_SCALE=1
for theme in omega rosette; do
  samples=(python.py symbols.js split)
  if [[ $theme == rosette ]]; then samples+=(sample.sql observatory.lua observatory.ini); fi
  for mode in dark light; do
    mkdir -p "$output/$theme/$mode"
    for sample in "${samples[@]}"; do
      for contrast in 0 1; do
        suffix=''
        if (( contrast )); then suffix=-hc; fi
        columns=86
        file="samples/$theme/$sample"
        focus='normal! 10G0'
        if [[ $sample == symbols.js ]]; then
          focus='set cursorline | normal! 9G0'
        elif [[ $sample == split ]]; then
          file=samples/shared/catalogue.py
          columns=100
          focus='set splitright | vsplit samples/shared/targets.js | runtime plugin/matchparen.vim | set cursorline | normal! 9G0f('
        fi
        export NEBULA_CAPTURE_COLUMNS="$columns"
        gvim -f -Nu NONE -U NONE -i NONE -n --noplugin \
          -c 'set rtp^=. guioptions= guifont=DejaVu\ Sans\ Mono\ 13' \
          -c "set lines=25 columns=$columns number laststatus=2 noruler noshowmode" \
          -c 'set guicursor=a:block-blinkon0' \
          -c 'syntax on' -c "set background=$mode" -c "let g:nebula_drift_${theme}_high_contrast=$contrast" -c "colorscheme nebula-drift-$theme" \
          -c 'set statusline=\ \ %t\ %=%{&filetype}\ \ ' -c "$focus" \
          -S scripts/capture-ready.vim "$file" &
        pid=$!
        trap 'kill "$pid" 2>/dev/null || true' EXIT
        if ! window=$(timeout 15 xdotool search --sync --onlyvisible --all --pid "$pid" \
            --name '^NebulaCaptureReady$'); then
          echo "GVim layout did not settle for $theme/$mode/$sample$suffix" >&2
          exit 1
        fi
        python3 scripts/capture_frame.py "${window%%$'\n'*}" "$output/$theme/$mode/${sample##*.}$suffix.png"
        kill "$pid"
        wait "$pid" || true
        trap - EXIT
      done
    done
  done
done
