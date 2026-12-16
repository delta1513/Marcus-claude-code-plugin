#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
cmd="$(read_command)"
if printf '%s' "$cmd" | grep -Eq "${SEP}(terraform|tf)([[:space:]]+-[^[:space:]]+)*[[:space:]]+apply([[:space:]]|$)"; then
  block "Blocked: 'terraform apply' (or 'tf apply') must be run manually by the user. Run 'terraform plan' and ask the user to review and apply it."
fi
exit 0
