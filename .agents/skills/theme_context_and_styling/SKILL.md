# Theme, Context, and Styling

- Access colors and text styles through `BuildContext` extensions such as `context.colors` and `context.[defined-styles]` instead of repeating `Theme.of(context)` calls in feature code.
- Keep semantic colors and typography tokens centralized in the theme layer or context extensions.
- Update the single-source token files first, then run `samdev theme sync` so generated theme files stay in sync.
- When you add a new color token or typography token, update the enum or token list in the source file and let `samdev theme sync` fan it out into the generated theme classes and context extensions.
- Keep Material 3 generic. Let `ColorScheme.fromSeed` come from the preset seed color, and keep product-specific language in your own theme extensions and custom text-style names.
- The color enum is the source of truth for color-token names, so rename or add enum entries there when the design language changes.
- Avoid ad hoc `TextStyle` and color definitions in features when a shared token already exists.
- Raw `Color(0x...)` values are acceptable in the theme system, gradients, or intentionally one-off art direction, but feature code should prefer semantic tokens first.
- When styling text, start from a shared typography token and use `copyWith` for small adjustments rather than building styles from scratch.
- For branded assets, use FlutterGen accessors after `samdev assets sync` instead of raw string paths.
