#!/bin/sh
# Starts the MCP server (or, with --claude-code-hook, the commit hook) that ships
# inside the CloudPilot desktop app, using the app's own executable as the runtime.
# The plugin holds no credentials: CloudPilot keeps them in the system keychain.

is_hook=0
for arg in "$@"; do [ "$arg" = "--claude-code-hook" ] && is_hook=1; done

find_app() {
  for app in "/Applications/CloudPilot.app" "$HOME/Applications/CloudPilot.app"; do
    if [ -x "$app/Contents/MacOS/CloudPilot" ]; then echo "$app"; return; fi
  done
  if command -v mdfind >/dev/null 2>&1; then
    mdfind "kMDItemCFBundleIdentifier == 'com.cloudpilot.desktop'" 2>/dev/null | head -n 1
  fi
}

APP="$(find_app)"
SCRIPT="$APP/Contents/Resources/mcp/cloudpilot-mcp.cjs"
if [ -z "$APP" ] || [ ! -f "$SCRIPT" ]; then
  if [ "$is_hook" = 1 ]; then cat >/dev/null; exit 0; fi
  echo "CloudPilot is not installed, or is older than 0.1.14. Download it from https://cloud-pilot.net, open it once, then restart Claude Code." >&2
  exit 1
fi

export ELECTRON_RUN_AS_NODE=1
export CLOUDPILOT_LAUNCH=1
exec "$APP/Contents/MacOS/CloudPilot" "$SCRIPT" "$@"
