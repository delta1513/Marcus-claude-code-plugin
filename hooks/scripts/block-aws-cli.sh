#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"
cmd="$(read_command)"
if printf '%s' "$cmd" | grep -Eq "${SEP}aws([[:space:]]|$)"; then
  block "Blocked: do not use the AWS CLI directly. Use the AWS MCP server instead: https://docs.aws.amazon.com/agent-toolkit/latest/userguide/what-is-agent-toolkit.html"
fi
exit 0
