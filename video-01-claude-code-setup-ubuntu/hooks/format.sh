#!/bin/bash
# Format the file Claude just edited, only if prettier is installed in the project.
FILE=$(jq -er '.tool_input.file_path // ""') || exit 0
[ -z "$FILE" ] && exit 0
case "$FILE" in
  *.ts|*.tsx|*.js|*.jsx|*.json) npx --no-install prettier --write "$FILE" >/dev/null 2>&1 ;;
esac
exit 0
