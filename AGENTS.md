# AGENTS.md

## Purpose

This repository is a Claude Code plugin. It is for personal and work use.

## Structure

- `.claude-plugin/plugin.json`: The plugin manifest.
- `.claude-plugin/marketplace.json`: The marketplace entry. Users install the plugin from it.
- `hooks/hooks.json`: The hook registration.
- `hooks/scripts/`: The hook scripts. `lib.sh` contains shared functions.

## Hooks

The hooks stop dangerous Bash commands before they run:

- `rm -r`. Use `rmdir`.
- `terraform apply`. The user must run it manually.
- The AWS CLI. Use the AWS MCP server.

A hook blocks a command with exit code 2. It writes the reason to stderr.

## Rules

- The scripts must operate on Linux and macOS. Use POSIX `grep -E` syntax. Do not use GNU-only flags.
- Keep `README.md` correct when you add or change a hook.

## Update this file

Update this file only for an important change that a future AI agent must know. Do not add small details.
