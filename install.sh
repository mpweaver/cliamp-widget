#!/usr/bin/env bash
set -euo pipefail

repo_url="https://github.com/mpweaver/cliamp-widget"
plugin_id="user.media-controls"

for command_name in omarchy jq cliamp ghostty; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    echo "Missing required command: $command_name" >&2
    exit 1
  fi
done

if omarchy plugin list --json | jq -e --arg id "$plugin_id" '.[] | select(.id == $id)' >/dev/null; then
  echo "$plugin_id is already installed"
  exit 0
fi

omarchy plugin add "$repo_url" --enable --yes
omarchy bar move "$plugin_id" --section right

echo "Installed $plugin_id in the right side of the Omarchy bar"
