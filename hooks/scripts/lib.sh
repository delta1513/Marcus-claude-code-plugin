#!/usr/bin/env bash
# Shared helpers for PreToolUse Bash hooks.
# Reads the hook JSON from stdin and prints the Bash command.
read_command() {
  local input
  input="$(cat)"
  if command -v jq >/dev/null 2>&1; then
    printf '%s' "$input" | jq -r '.tool_input.command // empty'
  else
    # Fallback without jq: inspect the raw JSON.
    printf '%s' "$input"
  fi
}

# Blocks the tool call: exit code 2 sends stderr back to Claude.
block() {
  printf '%s\n' "$1" >&2
  exit 2
}

# Command boundary: start of line or a shell separator/subshell char.
SEP='(^|[;&|(`$[:space:]])'
