#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
cmd="$(read_command)"
if printf '%s' "$cmd" | grep -Eq "${SEP}(terraform|tf|tofu|terragrunt)([[:space:]]+-[^[:space:]]+)*([[:space:]]+run-all)?[[:space:]]+apply(-all)?([[:space:]]|$)"; then
  block "Blocked: 'apply' (terraform, tf, tofu, terragrunt) must be run manually by the user. Run the matching 'plan' command and ask the user to review and apply it."
fi
exit 0
