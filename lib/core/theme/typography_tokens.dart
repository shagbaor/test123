class AppTypographyConfig {
  const AppTypographyConfig({
    this.fontFamily,
    this.baseHeight = 1.25,
    this.defaultLetterSpacing = -0.2,
    this.baseTextColor = 0xFF202020,
  });

  final String? fontFamily;
  final double baseHeight;
  final double defaultLetterSpacing;
  final int baseTextColor;
}

class AppTextStyleTokenSpec {
  const AppTextStyleTokenSpec({
    required this.name,
    required this.size,
    required this.weight,
    this.height,
    this.letterSpacing,
    this.materialSlot,
  });

  final String name;
  final double size;
  final int weight;
  final double? height;
  final double? letterSpacing;
  final String? materialSlot;
}

const appTypographyConfig = AppTypographyConfig(
  fontFamily: 'Inter',
);

const appTextStyleTokens = <AppTextStyleTokenSpec>[
  AppTextStyleTokenSpec(
    name: 'semiBold32',
    size: 32,
    weight: 600,
    height: 1.1,
    letterSpacing: -0.6,
    materialSlot: 'displayLarge',
  ),
  AppTextStyleTokenSpec(
    name: 'semiBold24',
    size: 24,
    weight: 600,
    height: 1.15,
    letterSpacing: -0.5,
    materialSlot: 'displayMedium',
  ),
  AppTextStyleTokenSpec(
    name: 'semiBold20',
    size: 20,
    weight: 600,
    height: 1.15,
    letterSpacing: -0.4,
  ),
  AppTextStyleTokenSpec(
    name: 'semiBold18',
    size: 18,
    weight: 600,
    height: 1.15,
    letterSpacing: -0.2,
  ),
  AppTextStyleTokenSpec(
    name: 'medium20',
    size: 20,
    weight: 500,
    height: 1.2,
    letterSpacing: -0.4,
    materialSlot: 'headlineLarge',
  ),
  AppTextStyleTokenSpec(
    name: 'medium18',
    size: 18,
    weight: 500,
    height: 1.2,
    letterSpacing: -0.2,
    materialSlot: 'titleLarge',
  ),
  AppTextStyleTokenSpec(
    name: 'medium16',
    size: 16,
    weight: 500,
    height: 1.24,
    letterSpacing: -0.1,
    materialSlot: 'titleMedium',
  ),
  AppTextStyleTokenSpec(
    name: 'regular14',
    size: 14,
    weight: 400,
    height: 1.4,
    letterSpacing: 0,
    materialSlot: 'bodyLarge',
  ),
  AppTextStyleTokenSpec(
    name: 'regular12',
    size: 12,
    weight: 400,
    height: 1.4,
    letterSpacing: 0,
    materialSlot: 'bodyMedium',
  ),
  AppTextStyleTokenSpec(
    name: 'regular13',
    size: 13,
    weight: 400,
    height: 1.4,
    letterSpacing: 0,
    materialSlot: 'bodySmall',
  ),
  AppTextStyleTokenSpec(
    name: 'medium24',
    size: 24,
    weight: 500,
    height: 1.15,
    letterSpacing: -0.5,
  ),
  AppTextStyleTokenSpec(
    name: 'medium22',
    size: 22,
    weight: 500,
    height: 1.15,
    letterSpacing: -0.4,
  ),
  AppTextStyleTokenSpec(
    name: 'semiBold16',
    size: 16,
    weight: 600,
    height: 1.1,
    letterSpacing: 0,
    materialSlot: 'labelLarge',
  ),
  AppTextStyleTokenSpec(
    name: 'semiBold14',
    size: 14,
    weight: 600,
    height: 1.2,
    letterSpacing: -0.1,
  ),
  AppTextStyleTokenSpec(
    name: 'semiBold12',
    size: 12,
    weight: 600,
    height: 1.2,
    letterSpacing: 0,
  ),
  AppTextStyleTokenSpec(
    name: 'medium14',
    size: 14,
    weight: 500,
    height: 1.3,
    letterSpacing: 0,
  ),
  AppTextStyleTokenSpec(
    name: 'medium12',
    size: 12,
    weight: 500,
    height: 1.3,
    letterSpacing: 0,
  ),
  AppTextStyleTokenSpec(
    name: 'medium10',
    size: 10,
    weight: 500,
    height: 1.3,
    letterSpacing: 0,
  ),
  AppTextStyleTokenSpec(
    name: 'regular10',
    size: 10,
    weight: 400,
    height: 1.4,
    letterSpacing: 0,
  ),
];
