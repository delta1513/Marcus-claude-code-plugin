#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
cmd="$(read_command)"
if printf '%s' "$cmd" | grep -Eq "${SEP}rm[[:space:]]+([^;&|]*[[:space:]])?(-[a-zA-Z]*[rR][a-zA-Z]*|--recursive)([[:space:]]|$)"; then
  block "Blocked: 'rm -r' is not allowed. Use 'rmdir' to remove empty directories, or delete files one by one with 'rm'. Ask the user if a recursive delete is truly needed."
fi
exit 0
