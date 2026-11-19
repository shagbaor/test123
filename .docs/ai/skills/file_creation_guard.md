# File Creation Guard

- Use this skill when an AI agent is about to create files inside a samdev-generated project.
- ALWAYS redirect manual file creation to `samdev scaffold` commands or MCP scaffold tools.
- Manual file creation (writing `*.dart` files to `lib/features/`) bypasses route wiring,
  provider registration, import management, codegen triggers, and template checks.
- Do NOT create files directly in `lib/features/`, `lib/core/`, or `lib/app/router.dart`.
- Do NOT modify `pubspec.yaml` to add dependencies the scaffold tools would add.
- If the samdev MCP server is active, use the `samdev_scaffold_*` tools. Otherwise use the CLI.

## Quick Reference

| If agent wants to... | Redirect to... |
|---|---|
| Create a new feature module | `samdev scaffold feature --name <name>` or `samdev_scaffold_feature` |
| Create a new screen | `samdev scaffold page --feature <f> --name <name>` or `samdev_scaffold_page` |
| Create a shared repository | `samdev scaffold repo --feature <f> --name <name>` or `samdev_scaffold_repo` |
| Create a notifier | `samdev scaffold notifier --feature <f> --name <name>` or `samdev_scaffold_notifier` |
| Create a shared widget | `samdev scaffold widget --name <name> --shared` or `samdev_scaffold_widget` |

## Allowed Manual Edits

- Editing existing scaffolded files to add business logic
- Editing `pubspec.yaml` to add dependencies that the scaffold tools do not manage
- Creating files outside `lib/` (tests, documentation, configs)
- Creating files in `lib/core/` that are not covered by scaffold commands
