# Theming System

- The theme layer uses Material 3 as a base with product-specific colors and
  typography exposed through `ThemeExtension`.
- Token files are the single source of truth. Generated files are never edited
  by hand.

## Token Source Files

All design tokens live in two files under `lib/core/theme/`:

| File | Purpose |
|------|---------|
| `color_tokens.dart` | `AppColorToken` enum + light/dark hex maps |
| `typography_tokens.dart` | `AppTextStyleTokenSpec` list with sizes, weights, heights |

After editing either file, run:

```bash
samdev theme sync
```

This regenerates `app_colors.dart` and `app_typography.dart`. **Never hand-edit
the generated files** — the header comment warns you.

## Color Tokens

Tokens use **semantic design-language names**, not Material slot names.

```dart
// color_tokens.dart
enum AppColorToken {
  brandPrimary,    // Primary brand accent
  brandSecondary,  // Secondary accent
  accentHighlight, // Highlight wash
  appCanvas,     // Application background
  cardSurface,   // Default surface
  inkHigh,       // Primary text color
  inkMid,        // Secondary text color
  lineSoft,      // Soft border color
  success,       // Success accent
  danger,        // Danger accent
  // ...
}
```

Each token has a light and dark hex value in `appColorTheme`. To add a color:
add the enum entry, add light/dark values, then `samdev theme sync`.

## Typography Tokens

Typography tokens define `name`, `size`, `weight`, `height`, `letterSpacing`,
and an optional `materialSlot` for the `TextTheme` bridge.

```dart
// typography_tokens.dart
const appTextStyleTokens = <AppTextStyleTokenSpec>[
  AppTextStyleTokenSpec(name: 'h1',    size: 40, weight: 700, materialSlot: 'displayLarge'),
  AppTextStyleTokenSpec(name: 'h2',    size: 32, weight: 700, materialSlot: 'displayMedium'),
  AppTextStyleTokenSpec(name: 'h3',    size: 26, weight: 700, materialSlot: 'headlineLarge'),
  AppTextStyleTokenSpec(name: 'title', size: 18, weight: 600, materialSlot: 'titleLarge'),
  AppTextStyleTokenSpec(name: 'body',  size: 16, weight: 400, materialSlot: 'bodyMedium'),
  AppTextStyleTokenSpec(name: 'label', size: 14, weight: 600, materialSlot: 'labelMedium'),
  AppTextStyleTokenSpec(name: 'caption', size: 12, weight: 400, materialSlot: 'labelSmall'),
  // ...
];
```

## ThemeExtension Exposure

`AppColors` and `AppTypography` are exposed as `ThemeExtension` instances on
the `ThemeData`. The base theme uses `ColorScheme.fromSeed` for Material 3
defaults; product-specific colors live in the extension.

```dart
// app_theme.dart
static ThemeData _theme({required Brightness brightness, required AppColors colors}) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: const Color(AppColors.seedColorValue),
    brightness: brightness,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    extensions: [colors],           // AppColors available via ThemeExtension
    textTheme: AppTypography.textTheme().apply(
      bodyColor: AppTypography.defaultColor,
      displayColor: AppTypography.defaultColor,
    ),
    // ...
  );
}
```

## Context Extensions

Access colors and typography through `BuildContext` extensions instead of
`Theme.of(context)`.

```dart
// ✅ Preferred
context.colors.brandPrimary
context.colors.inkHigh
context.typography.h1
context.typography.body

// ❌ Avoid
Theme.of(context).colorScheme.primary
Theme.of(context).textTheme.bodyMedium
```

The extensions pull `AppColors` and `AppTypography` from the theme extensions
in a single lookup.

## Shared UI Primitives

Prefer app-owned widgets over raw Material equivalents:

| Primitive | Purpose |
|-----------|---------|
| `AppButton` | Primary, secondary, destructive, loading actions |
| `AppTextField` | Validation, password visibility, shared focus handling |
| `AppShimmer` | Loading placeholder skeleton |
| `AppBottomSheet` | Consistent dismissal, padding, and shell behavior |
| `UnfocusWrapper` | Dismiss keyboard on tap outside input |

If a pattern appears in multiple features, extract or reuse a core widget
instead of duplicating layout and styling. If a primitive needs special styling,
extend it rather than reimplementing the whole component tree.

## Spacing: Gap over SizedBox

Use `Gap` for spacing between widgets. Use `SizedBox` only for explicit fixed
sizing (e.g., constraining a widget to a specific width/height).

```dart
// ✅ Spacing
Column(
  children: [
    Text('Title'),
    const Gap(16),
    Text('Subtitle'),
  ],
)

// ✅ Explicit sizing
SizedBox(width: 48, height: 48, child: Icon(Icons.star))

// ❌ Spacing with SizedBox
SizedBox(height: 16)
```

## Responsive Sizing

Use `.sw` and `.sh` screen-proportional helpers derived from a design artboard
(e.g., 375×812). These scale dimensions relative to the device screen.

```dart
Padding(
  padding: EdgeInsets.symmetric(horizontal: 20.sw),
  child: Text('Hello', style: context.typography.h1.copyWith(fontSize: 24.sp)),
)
```

Use them for layouts that should scale; use fixed values for icon sizes and
border radii.

## Rules

- **Never hand-edit** `app_colors.dart` or `app_typography.dart`. Edit
  `color_tokens.dart` or `typography_tokens.dart`, then run
  `samdev theme sync`.
- Prefer semantic token names (`context.colors.inkMid`) over raw
  `Color(0x...)` values. Raw hex is acceptable only in the theme system itself,
  gradients, or intentional one-off art direction.
- Start text styling from a shared typography token and use `copyWith` for
  small adjustments rather than building styles from scratch.
- Avoid ad-hoc `TextStyle` and color definitions when a shared token exists.
  For branded assets, use FlutterGen accessors after `samdev assets sync`.
