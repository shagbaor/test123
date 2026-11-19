# Assets and FlutterGen

- Use FlutterGen-generated accessors for assets instead of raw string paths in
  feature code.
- Add new assets under `assets/images/` and `assets/fonts/` first, then run
  `samdev assets sync`.
- Prefer the generated `Assets.*` API for images and SVGs, and generated font
  helpers once font families are declared in `pubspec.yaml`.
- Keep asset declarations in `pubspec.yaml` aligned with the generated asset
  tree.
- Do not hardcode repeated asset paths in feature code when a generated
  accessor exists.
- When a request is about branding assets, logo changes, image imports, or
  fonts, check whether the asset should be added to `assets/` and synced before
  writing feature code.
- For fonts, remember that FlutterGen only exposes what is declared in
  `pubspec.yaml`, so the font family entry is part of the workflow.

## Typical Flow

- Add the file to `assets/images/`, `assets/fonts/`, or the relevant asset
  folder first.
- Declare it in `pubspec.yaml` if FlutterGen needs to expose it.
- Run `samdev assets sync`.
- Use the generated accessor from `lib/gen/` in pages and widgets.

## Rules

- Do not hardcode asset paths in feature code when a generated accessor exists.
- Do not skip `pubspec.yaml` for fonts or asset families that need codegen.
- Keep asset naming stable and descriptive so the generated accessors remain
  easy to read in prompts and scaffolds.
