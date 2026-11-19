# Samdev CLI Workflows

Use this skill when you are operating `samdev` from the terminal or when you
are teaching another AI how to use the CLI without memorizing command shapes
or modifier names.

## Mental Model

- `samdev create app` turns the bundled template into a new Flutter project.
- `samdev scaffold feature` owns the shared feature boundary and the shared
  repository for that feature.
- `samdev scaffold page` adds a screen inside an existing feature and can be
  page-only, notifier-backed, paginated, or all of the above.
- `samdev scaffold notifier` creates page-level state orchestration and can be
  standalone until a repo is bootstrapped later.
- `samdev scaffold repo` is only for the shared feature repository.
- `samdev ai sync` fans out `.docs/ai/` into editor/provider-specific outputs.
- `samdev ai migrate` upgrades older projects to the current workflow and
  scaffold contract.
- `samdev theme sync` and `samdev assets sync` keep theme and FlutterGen output
  in sync with the project source files.

## How To Think About The CLI

- For zero-prompt runs, pass every promptable argument and modifier explicitly.
  When a command supports paired booleans, choose the side you want and pass it
  directly instead of letting the CLI guess.
- Prefer the fullest command shape when an AI is driving the terminal. That
  keeps the run efficient and avoids token waste.
- If you need a whole new app, start with `samdev create app`.
- If you need a module boundary and its shared repository, start with
  `samdev scaffold feature`.
- If you need a screen inside a module, use `samdev scaffold page`.
- If you need page-level state wiring, add `--with-notifier`.
- If the screen is purely visual, use `--no-with-notifier`.
- If the screen scrolls through pages of data, add `--paginated`.
- If the route must be protected, add `--guarded`.
- If the notifier should release itself when no longer observed, add
  `--auto-dispose`.
- If you need the shared feature repository later, use `samdev scaffold repo`
  instead of creating a second page-local repository.
- If you are changing AI instructions, edit `.docs/ai/` first, then run
  `samdev ai sync`.
- If you are upgrading a project that predates the current workflow contract,
  run `samdev ai migrate` before generating new scaffolds.
- If you need a new AI skill, use `samdev ai skill add` to create the canonical
  file, then `samdev ai sync` to project it everywhere.
- If you need to revise the canonical AI rules file, edit `.docs/ai/rules.md`
  as the source of truth and then run `samdev ai sync`.

## Command Reference

### `samdev create app`

Creates a fresh Flutter app from the bundled runtime template.

**Aggressive Exhaustive Flags & Modifiers:**
- `--name` | `--project-name` (String): The package name for the new app (e.g., `my_app`). Must be snake_case.
- `--display-name` (String): Human-readable app label (e.g., `"My App"`).
- `--org` (String): Organization domain prefix (e.g., `co.myorg`). Used to derive default bundle ID.
- `--bundle-id` (String): Explicit full bundle identifier (e.g., `co.myorg.my_app`).
- `--output` (String): Explicit destination folder path for the new app.
- `--template-root` (String): Override the embedded template source directory.
- `--force` (Boolean flag): Overwrite the destination folder if it exists without interactive prompt.
- `--help`, `-h` (Boolean flag): Show help text.

**Behavior:**
- The CLI prompts interactively if required values are missing. Passing ALL flags bypasses prompts.
- Boots a real Flutter app first, then overlays the samdev runtime template payload.
- Does NOT copy CLI repo docs or core repo tool source.

**Aggressive Zero-Prompt Recipe:**
```bash
samdev create app \
  --name my_app \
  --display-name "My App" \
  --org co.myorg \
  --bundle-id co.myorg.my_app \
  --output /Users/me/Projects/my_app \
  --template-root /Users/me/Templates/samdev-runtime \
  --force
```

### `samdev ai sync`

Synchronizes the app-local canonical AI docs into provider-specific outputs (`.agents/`, `.github/copilot-instructions.md`, `.cursor/rules/`, `AGENTS.md`).

**Aggressive Exhaustive Flags & Modifiers:**
- `--path` (String): Target a specific Flutter project root (defaults to current dir).
- `--help`, `-h` (Boolean flag): Show help text.

**Behavior:**
- Always run this after editing canonical docs inside `.docs/ai/` manually or via `skill add`.

**Aggressive Zero-Prompt Recipe:**
```bash
samdev ai sync --path /Users/me/Projects/my_app
```

### `samdev ai migrate`

Upgrades older generated apps to the current AI docs and scaffold guidance.

**Aggressive Exhaustive Flags & Modifiers:**
- `--path` (String): Target a specific Flutter project root (defaults to current dir).
- `--help`, `-h` (Boolean flag): Show help text.

**Behavior:**
- Walks every markdown file under `templates/ai/`, diffs against the project's `.docs/ai/`, and merges missing blocks. Preserves existing project notes.

**Aggressive Zero-Prompt Recipe:**
```bash
samdev ai migrate --path /Users/me/Projects/my_app
```

### `samdev ai skill add`

Creates a new canonical skill file in `.docs/ai/skills/`.

**Aggressive Exhaustive Flags & Modifiers:**
- `--name` (String): File name in snake_case (e.g., `page_hygiene`).
- `--title` (String): Human-readable skill title (e.g., `"Page Hygiene"`). Default derived from slug.
- `--description` (String): Short explanation of when to use the skill.
- `--path` (String): Target a specific Flutter project root (defaults to current dir).
- `--help`, `-h` (Boolean flag): Show help text.

**Aggressive Zero-Prompt Recipe:**
```bash
samdev ai skill add \
  --name page_hygiene \
  --title "Page Hygiene" \
  --description "Keep screens readable without over-extracting tiny widgets." \
  --path /Users/me/Projects/my_app
```

### `samdev scaffold feature`

Creates a new feature boundary. This is the **only** command that constructs the shared feature repository.

**Aggressive Exhaustive Flags & Modifiers:**
- `--name` (String): Feature folder name in snake_case (e.g., `activity_feed`).
- `--path` (String): Target a specific Flutter project root (defaults to current dir).
- `--preset` (String): Structural layout preset identifier.
- `--model` (String): Domain model name for CRUD templates.
- `--child-of` (String): Name of the parent feature if nesting logic.
- `--replace` (String): Safely deletes a target feature before generating this one, atomically taking over its routing slot.
- `--param` (Repeatable String): Dynamic typed parameters injected into the page/route (e.g., `--param "id:String"`).
- `--authenticated` / `--no-authenticated` (Boolean flag pair): Sets whether the generated notifier is auth-bound. Default is `--authenticated`.
- `--route` / `--no-route` (Boolean flag pair): Registers the initial page in auto_route. Default is `--route`.
- `--auto-dispose` / `--no-auto-dispose` (Boolean flag pair): Disposes the provider when unobserved. Default is `--no-auto-dispose`.
- `--force` (Boolean flag): Overwrite existing files.
- `--help`, `-h` (Boolean flag): Show help text.

**Aggressive Zero-Prompt Recipe (Fully Explicit):**
```bash
samdev scaffold feature \
  --name activity_feed \
  --preset list \
  --model ActivityItem \
  --param "userId:String" \
  --authenticated \
  --route \
  --replace legacy_feed \
  --no-auto-dispose \
  --force
```

### `samdev remove feature`

Safely deletes a feature boundary, stripping its code and erasing its auto_route signatures.

**Aggressive Exhaustive Flags & Modifiers:**
- `--name` (String): Target feature folder name in snake_case.
- `--path` (String): Target a specific Flutter project root.
- `--help`, `-h` (Boolean flag): Show help text.

**Aggressive Zero-Prompt Recipe:**
```bash
samdev remove feature --name legacy_feed
```

### `samdev scaffold page`

Creates a page inside an existing feature. Capable of attaching page-local notifiers, routing, and pagination mixins.

**Aggressive Exhaustive Flags & Modifiers:**
- `--feature` (String): Parent feature folder name.
- `--name` (String): Page file name in snake_case.
- `--path` (String): Target a specific Flutter project root.
- `--preset` (String): Layout preset identifier.
- `--model` (String): Domain model bound to the view.
- `--child-of` (String): Parent feature nested reference.
- `--param` (Repeatable String): View properties injected (e.g., `--param "id:String" --param "title:String?"`).
- `--stateful` / `--no-stateful` (Boolean flag pair): Generates a StatefulWidget. Default infers from with-notifier.
- `--with-notifier` / `--no-with-notifier` (Boolean flag pair): Generates page-level state/notifier wiring.
- `--paginated` / `--no-paginated` (Boolean flag pair): Injects `PaginatedScrollMixin` and list logic. 
- `--authenticated` / `--no-authenticated` (Boolean flag pair): Auth-bound state behavior.
- `--guarded` / `--no-guarded` (Boolean flag pair): Protect the route with auth middleware. Default true.
- `--auto-dispose` / `--no-auto-dispose` (Boolean flag pair): Disposes the notifier provider.
- `--route` / `--no-route` (Boolean flag pair): Add route to the router. Default true.
- `--force` (Boolean flag): Overwrite existing files.
- `--help`, `-h` (Boolean flag): Show help text.

**Aggressive Zero-Prompt Recipe (Fully Explicit with Notifier & Router):**
```bash
samdev scaffold page \
  --feature activity_feed \
  --name browse \
  --preset full_screen \
  --model ActivityItem \
  --param "filterId:String?" \
  --stateful \
  --with-notifier \
  --paginated \
  --authenticated \
  --guarded \
  --auto-dispose \
  --route \
  --force
```

**Aggressive Zero-Prompt Recipe (Pure Visual Page, No State, No Route):**
```bash
samdev scaffold page \
  --feature activity_feed \
  --name item_details \
  --no-stateful \
  --no-with-notifier \
  --no-paginated \
  --no-authenticated \
  --no-guarded \
  --no-auto-dispose \
  --no-route \
  --force
```

### `samdev scaffold repo`

Creates the shared feature repository interface and implementation. Use only for module-level repos.

**Aggressive Exhaustive Flags & Modifiers:**
- `--feature` (String): Parent feature folder name.
- `--name` (String): Repository file name in snake_case.
- `--path` (String): Target a specific Flutter project root.
- `--model` (String): Type name of the domain object returned by the repository API (e.g. `ActivityItem`).
- `--force` (Boolean flag): Overwrite existing files.
- `--help`, `-h` (Boolean flag): Show help text.

**Aggressive Zero-Prompt Recipe:**
```bash
samdev scaffold repo \
  --feature activity_feed \
  --name activity_feed \
  --model ActivityItem \
  --force
```

### `samdev scaffold notifier`

Creates a standalone notifier and state module for a page or sub-feature.

**Aggressive Exhaustive Flags & Modifiers:**
- `--feature` (String): Parent feature folder.
- `--name` (String): Notifier file name.
- `--path` (String): Target a specific Flutter project root.
- `--model` (String): Type name of the domain object managed by the notifier state.
- `--authenticated` / `--no-authenticated` (Boolean flag pair): Generates AuthBoundNotifier if requested.
- `--auto-dispose` / `--no-auto-dispose` (Boolean flag pair): Provider disposal rule.
- `--force` (Boolean flag): Overwrite existing files.
- `--help`, `-h` (Boolean flag): Show help text.

**Aggressive Zero-Prompt Recipe:**
```bash
samdev scaffold notifier \
  --feature activity_feed \
  --name filters \
  --model FilterConfig \
  --no-authenticated \
  --auto-dispose \
  --force
```

### `samdev scaffold widget`

Creates a shared or feature-local reusable UI widget.

**Aggressive Exhaustive Flags & Modifiers:**
- `--name` (String): Widget file name in snake_case.
- `--feature` (String): Localize to a specific feature folder.
- `--shared` (Boolean flag): Target `lib/core/widget` instead of a feature module. Needs either `--shared` or `--feature`.
- `--path` (String): Target a specific Flutter project root.
- `--force` (Boolean flag): Overwrite existing files.
- `--help`, `-h` (Boolean flag): Show help text.

**Aggressive Zero-Prompt Recipe (Feature Widget):**
```bash
samdev scaffold widget \
  --feature activity_feed \
  --name activity_card \
  --force
```

**Aggressive Zero-Prompt Recipe (Shared Core Widget):**
```bash
samdev scaffold widget \
  --name gradient_button \
  --shared \
  --force
```

### `samdev theme sync` & `samdev assets sync`

Regenerates derived output from core token/asset inputs.

**Aggressive Exhaustive Flags:**
- `--path` (String): Target a specific Flutter project root.
- `--help`, `-h` (Boolean flag)

**Aggressive Zero-Prompt Recipe:**
```bash
samdev theme sync --path /Users/me/Projects/my_app
samdev assets sync --path /Users/me/Projects/my_app
```

### `samdev doctor`

Validates that the Flutter project layout matches the expected Samdev template contract.

**Aggressive Exhaustive Flags:**
- `--path` (String): Target a specific Flutter project root.
- `--fix` (Boolean flag): Attempt to auto-heal missing route markers and regenerate broken source mappings.
- `--help`, `-h` (Boolean flag)

**Aggressive Zero-Prompt Recipe:**
```bash
samdev doctor --path /Users/me/Projects/my_app --fix
```

### `samdev uninstall`

Removes the local launcher and PATH entries. No explicit modifiers.

### `samdev ai lock`

Manages concurrency locks so multiple AI agents do not collide when working in parallel.
**DO NOT MANUALLY EDIT `.ai_locks/` FILES.** You must exclusively use this command to manage locks.

**Subcommands & Modifiers:**
- `status`: Lists all currently locked domains and the platform holding them.
- `acquire`: Requests a lock.
  - `--task` (String) [Required]: Name of the logical task/feature.
  - `--platform` (String): Name of your AI platform (e.g., `cursor`, `copilot`, `gemini`).
- `release`: Removes the active lock.
  - `--task` (String) [Required]: Name of the logical task/feature.

**Aggressive Zero-Prompt Recipe (Check, Acquire, Release):**
```bash
samdev ai lock status
samdev ai lock acquire --task fix_auth_routing --platform gemini
# ... perform work ...
samdev ai lock release --task fix_auth_routing
```

## Practical Flows & Aggressive AI Rules

- AI agents **must absolutely never** trigger a prompt-based interactive invocation of parsing logic. ALWAYS spell out both `--no-stateful` / `--stateful` equivalents.
- If notifier wiring is requested and the repo is missing, keep the notifier standalone. Do NOT invent a repo.
- Keep `.docs/ai/` as the canonical source.

<!-- samdev migrate start: skills/samdev_cli_workflows.md -->
## Samdev template additions

- Source: `templates/ai/skills/samdev_cli_workflows.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

## CRITICAL: Never Create Files Manually

**Before doing ANY file creation in a samdev project, read this section.**

- NEVER create feature folders, page files, notifier files, repo files, or
  widget files by hand (writing Dart source directly to `lib/features/`).
- ALWAYS use the `samdev scaffold` commands or the `samdev_scaffold_*` MCP tools.
- The scaffold tools handle: route wiring, provider registration, import
  management, codegen triggers, and correct boilerplate. Manual creation
  skips ALL of this and produces broken projects.
- If you have the samdev MCP server connected, use the `samdev_scaffold_*`
  tools — they expose every modifier as a typed parameter.

| Task | Tool/Command |
|---|---|
| New feature | `samdev_scaffold_feature` or `samdev scaffold feature --name <n>` |
| New page | `samdev_scaffold_page` or `samdev scaffold page --feature <f> --name <n>` |
| New repo | `samdev_scaffold_repo` or `samdev scaffold repo --feature <f> --name <n>` |
| New notifier | `samdev_scaffold_notifier` or `samdev scaffold notifier --feature <f> --name <n>` |
| New widget | `samdev_scaffold_widget` or `samdev scaffold widget --name <n>` |
| Sync AI docs | `samdev_ai_sync` or `samdev ai sync` |
| Sync theme | `samdev_theme_sync` or `samdev theme sync` |
| Sync assets | `samdev_assets_sync` or `samdev assets sync` |

<!-- samdev migrate end: skills/samdev_cli_workflows.md -->
