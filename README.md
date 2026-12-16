# marcus-claude-code-plugin

A personal Claude Code plugin for my day-to-day work.

## Installation

Inside Claude Code, add this repository as a plugin marketplace, then install the plugin:

```
/plugin marketplace add delta1513/Marcus-claude-code-plugin
/plugin install marcus-claude-code-plugin@marcus-claude-code-plugin
```

Restart Claude Code to load the hooks. Requirements: Linux or macOS, `bash`, and (recommended) `jq`.

To update later:

```
/plugin marketplace update marcus-claude-code-plugin
```

## Hooks

| Hook | Blocks | Recommends |
| --- | --- | --- |
| `block-rm-recursive.sh` | `rm -r`, `rm -rf`, `rm --recursive` | `rmdir` |
| `block-terraform-apply.sh` | `terraform apply`, `tf apply`, `tofu apply`, `terragrunt apply`, `terragrunt run-all apply` | User runs it manually |
| `block-aws-cli.sh` | `aws ...` (except `aws agent-toolkit ...`) | [AWS MCP server](https://docs.aws.amazon.com/agent-toolkit/latest/userguide/what-is-agent-toolkit.html) |

## Details

<!-- TODO: Add details about this plugin. -->
