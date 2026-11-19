# Codegen and Tooling

- Treat `tool/` as a first-class workflow layer, not a random scripts folder.
- Use `samdev create app` when turning the template into a new app.
- Use `samdev scaffold feature`, `samdev scaffold page`, `samdev scaffold repo`,
  and `samdev scaffold notifier` for feature boilerplate.
- Use `samdev scaffold feature` when you need the shared feature repo and the
  initial module boundary.
- Use `samdev scaffold page` to patch the router and run `lean_builder`
  automatically, and let it prompt for notifier, pagination, stateful, and
  guarded route options.
- `samdev scaffold page` does not create a repository for you. If the feature
  repo already exists, page/notifier scaffolding can point at it; otherwise the
  generated notifier stays standalone and repo-free.
- Use `samdev scaffold notifier` when you need a page-level notifier/state pair.
  It should reuse the feature repo when present, but stay standalone when the
  repo is missing.
- Use `samdev` subcommands for repeatable app maintenance, theme sync,
  asset sync, and AI sync.
- Use `samdev theme sync` after editing theme token source files.
- Use `samdev assets sync` after adding or renaming generated assets.
- Use `samdev ai sync` after editing canonical AI docs.
- Use `samdev ai migrate` when an older project needs the current scaffold
  guidance and docs shape.
- `samdev ai migrate` is template-driven. It walks every markdown file under
  `templates/ai/`, diffs those files against the project's `.docs/ai/`, and
  merges missing guidance without deleting project-specific notes.
- New template docs are picked up automatically by migration, so the workflow
  stays data-driven instead of hardcoding per-skill copy logic.
- Use `samdev ai skill add` when you want to add a new project-local canonical
  skill file under `.docs/ai/skills/`.
- If the AI is creating or refining guidance for a project, it should author the
  canonical file through the Samdev workflow first, then run `samdev ai sync`
  so every provider receives the same content.
- Do not hand-create provider-specific AI files when the canonical `.docs/ai/`
  source is available.
- Use `samdev ai migrate` before adding new scaffold-aware AI guidance to an
  older project so the project gets the newer command semantics first.
- Use `samdev scaffold page` for feature pages, then `samdev scaffold repo`
  later only if the feature needs a shared data layer.
- Run `dart run lean_builder build` after changing routes or injectable services.
- Keep generated editor instruction files in sync with `.docs/ai/` inside the generated app.
- Prefer generated code over hand-maintained duplicates whenever a tool can derive the output.

<!-- samdev migrate start: skills/codegen_and_tooling.md -->
## Samdev template additions

- Source: `templates/ai/skills/codegen_and_tooling.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

- **Only `lean_builder` is used for code generation.** Never reference,
  mention, or hallucinate "ViewBuilder" or any other codegen tool. This
  project uses `lean_builder` for route codegen and injectable
  registration.

<!-- samdev migrate end: skills/codegen_and_tooling.md -->
