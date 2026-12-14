#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
plugin_name="thoropass-compliance"
plugin_dir="$repo_root/plugins/$plugin_name"
openai_dir="$repo_root/openai"

openai_version="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version"])' "$openai_dir/plugin.json")"
claude_version="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version"])' "$plugin_dir/.claude-plugin/plugin.json")"
if [[ "$openai_version" != "$claude_version" ]]; then
  echo "Version mismatch: openai/plugin.json is $openai_version, .claude-plugin/plugin.json is $claude_version" >&2
  exit 1
fi

output="${1:-$repo_root/$plugin_name-$openai_version.zip}"
case "$output" in
  /*) ;;
  *) output="$PWD/$output" ;;
esac

staging="$(mktemp -d)"
trap 'rm -rf "$staging"' EXIT
package="$staging/$plugin_name"

mkdir -p "$package/.codex-plugin" "$package/assets"
cp -R "$plugin_dir/skills" "$package/skills"
cp "$plugin_dir/.mcp.json" "$package/.mcp.json"
cp "$openai_dir/plugin.json" "$package/.codex-plugin/plugin.json"
cp "$openai_dir/README.md" "$package/README.md"
cp "$plugin_dir/.claude-plugin/icon.png" "$package/assets/logo.png"
find "$package" -name .DS_Store -delete

rm -f "$output"
(cd "$staging" && zip -qrX "$output" "$plugin_name")
echo "$output"
