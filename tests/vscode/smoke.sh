#!/bin/sh
# Run from the repository root. The second argument selects the editor CLI.
set -eu
vsix=${1:?Pass the path to a VSIX}
editor=${2:-code}
profile=$(mktemp -d)
trap 'rm -rf "$profile"' EXIT
mkdir -p "$profile/data/User"
cat > "$profile/data/User/settings.json" <<'JSON'
{
  "workbench.startupEditor": "none",
  "workbench.tips.enabled": false,
  "workbench.secondarySideBar.defaultVisibility": "hidden",
  "workbench.activityBar.location": "hidden",
  "window.autoDetectColorScheme": false,
  "window.autoDetectHighContrast": false,
  "editor.minimap.enabled": false,
  "editor.fontSize": 16,
  "telemetry.telemetryLevel": "off",
  "update.mode": "none",
  "extensions.autoUpdate": false,
  "chat.disableAIFeatures": true
}
JSON
export NEBULA_RESULT="$profile/result"
set -- --user-data-dir "$profile/data" --extensions-dir "$profile/extensions"
"$editor" "$@" --install-extension "$vsix"
"$editor" "$@" --wait --disable-gpu --skip-welcome --skip-release-notes \
  --extensionDevelopmentPath="$PWD/tests/vscode" --extensionTestsPath="$PWD/tests/vscode/smoke.js"
test "$(cat "$NEBULA_RESULT")" = passed
