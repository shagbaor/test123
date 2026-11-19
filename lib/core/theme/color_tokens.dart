
enum AppColorToken {
  vpPrimary,
  vpSecondary,
  vpAccent,
  vpGrey,
  vpWhite,
  vpTextColor,
  vpMuteText,
  vpIconColor,
  vpStroke,
  vpGray100,
  vpRed,
  vpLightGrey,
  vpGreen,
  vpGreenLight,
  vpInputBg,
  vpDivider,
  gray50,
  iconOrange,
  walletGreen,
  walletGreenDark,
  walletGreenLight,
  walletRed,
  walletGreenBg,
  walletRedBg,
  walletOrangeBg,
  walletMintBg,
  walletTealBg,
  walletPurpleBg,
  walletYellowBg,
  walletAmberBg,
  walletAmber,
  walletOrange,
  walletBrown,
  walletTeal,
  walletTealDark,
  walletPurple,
  walletVisaBg,
  walletMastercardBg,
  walletBankBgStart,
  walletBankBgEnd,
}

class AppColorTokenSpec {
  const AppColorTokenSpec({required this.token, required this.description});

  final AppColorToken token;
  final String description;
}

class AppColorThemeSpec {
  const AppColorThemeSpec({
    required this.seedColor,
    required this.light,
    required this.dark,
  });

  final int seedColor;
  final Map<AppColorToken, int> light;
  final Map<AppColorToken, int> dark;
}

const appColorTokens = <AppColorTokenSpec>[
  AppColorTokenSpec(
    token: AppColorToken.vpPrimary,
    description: 'Primary brand color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpSecondary,
    description: 'Secondary brand color',
  ),
  AppColorTokenSpec(token: AppColorToken.vpAccent, description: 'Accent color'),
  AppColorTokenSpec(
    token: AppColorToken.vpGrey,
    description: 'Grey background',
  ),
  AppColorTokenSpec(token: AppColorToken.vpWhite, description: 'White surface'),
  AppColorTokenSpec(
    token: AppColorToken.vpTextColor,
    description: 'Primary text color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpMuteText,
    description: 'Muted text color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpIconColor,
    description: 'Icon color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpStroke,
    description: 'Stroke and border color',
  ),
  AppColorTokenSpec(token: AppColorToken.vpGray100, description: 'Gray 100'),
  AppColorTokenSpec(
    token: AppColorToken.vpRed,
    description: 'Red accent / danger',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpLightGrey,
    description: 'Light grey surface',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpGreen,
    description: 'Green action / success color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpGreenLight,
    description: 'Light green tint for selected states',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpInputBg,
    description: 'Input field background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.vpDivider,
    description: 'Divider line color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.gray50,
    description: 'Gray 50 color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.iconOrange,
    description: 'Orange icon color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletGreen,
    description: 'Bright green for wallet credit',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletGreenDark,
    description: 'Dark green for balance card',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletGreenLight,
    description: 'Light green for balance card end',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletRed,
    description: 'Red for debit/danger',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletGreenBg,
    description: 'Light green background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletRedBg,
    description: 'Light red background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletOrangeBg,
    description: 'Light orange background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletMintBg,
    description: 'Light mint background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletTealBg,
    description: 'Light teal background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletPurpleBg,
    description: 'Light purple background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletYellowBg,
    description: 'Light yellow background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletAmberBg,
    description: 'Light amber background',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletAmber,
    description: 'Amber color for alerts',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletOrange,
    description: 'Orange color for icons',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletBrown,
    description: 'Brown color for alert text',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletTeal,
    description: 'Teal color for icons',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletTealDark,
    description: 'Dark teal for icons',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletPurple,
    description: 'Purple color for icons',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletVisaBg,
    description: 'Visa card background color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletMastercardBg,
    description: 'Mastercard card background color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletBankBgStart,
    description: 'Bank background start color',
  ),
  AppColorTokenSpec(
    token: AppColorToken.walletBankBgEnd,
    description: 'Bank background end color',
  ),
];

const appColorTheme = AppColorThemeSpec(
  seedColor: 0xFF0F3D2E,
  light: {
    AppColorToken.vpPrimary: 0xFF0F3D2E,
    AppColorToken.vpSecondary: 0xFF28A37B,
    AppColorToken.vpAccent: 0xFF7ED953,
    AppColorToken.vpGrey: 0xFFF9FAFB,
    AppColorToken.vpWhite: 0xFFFFFFFF,
    AppColorToken.vpTextColor: 0xFF202020,
    AppColorToken.vpMuteText: 0xFFA3A4A6,
    AppColorToken.vpIconColor: 0xFF6B7280,
    AppColorToken.vpStroke: 0xFFF0F0F0,
    AppColorToken.vpGray100: 0xFFE0E0E0,
    AppColorToken.vpRed: 0xFFFF383C,
    AppColorToken.vpLightGrey: 0xFFF3F4F6,
    AppColorToken.vpGreen: 0xFF2E8B57,
    AppColorToken.vpGreenLight: 0xFFE8F5E9,
    AppColorToken.vpInputBg: 0xFFF5F5F5,
    AppColorToken.vpDivider: 0xFFE5E7EB,
    AppColorToken.gray50: 0x1A2B2B2B,
    AppColorToken.iconOrange: 0xFFFDBA74,
    AppColorToken.walletGreen: 0xFF22C55E,
    AppColorToken.walletGreenDark: 0xFF16A34A,
    AppColorToken.walletGreenLight: 0xFF4ADE80,
    AppColorToken.walletRed: 0xFFEF4444,
    AppColorToken.walletGreenBg: 0xFFF0FDF4,
    AppColorToken.walletRedBg: 0xFFFEF2F2,
    AppColorToken.walletOrangeBg: 0xFFFFF7ED,
    AppColorToken.walletMintBg: 0xFFECFDF5,
    AppColorToken.walletTealBg: 0xFFF0FDFA,
    AppColorToken.walletPurpleBg: 0xFFF5F3FF,
    AppColorToken.walletYellowBg: 0xFFFEF9C3,
    AppColorToken.walletAmberBg: 0xFFFEF3C7,
    AppColorToken.walletAmber: 0xFFF59E0B,
    AppColorToken.walletOrange: 0xFFF97316,
    AppColorToken.walletBrown: 0xFF92400E,
    AppColorToken.walletTeal: 0xFF10B981,
    AppColorToken.walletTealDark: 0xFF14B8A6,
    AppColorToken.walletPurple: 0xFF8B5CF6,
    AppColorToken.walletVisaBg: 0xFF1E293B,
    AppColorToken.walletMastercardBg: 0xFFE11D48,
    AppColorToken.walletBankBgStart: 0xFFF97316,
    AppColorToken.walletBankBgEnd: 0xFFEA580C,
  },
  dark: {
    AppColorToken.vpPrimary: 0xFF67E39C,
    AppColorToken.vpSecondary: 0xFF69E5D8,
    AppColorToken.vpAccent: 0xFF7ED953,
    AppColorToken.vpGrey: 0xFF0D1019,
    AppColorToken.vpWhite: 0xFF171C28,
    AppColorToken.vpTextColor: 0xFFF7F8FC,
    AppColorToken.vpMuteText: 0xFFA3A4A6,
    AppColorToken.vpIconColor: 0xFFADB5C8,
    AppColorToken.vpStroke: 0xFF293244,
    AppColorToken.vpGray100: 0xFF42506A,
    AppColorToken.vpRed: 0xFFFFA0A0,
    AppColorToken.vpLightGrey: 0xFF2A2D35,
    AppColorToken.vpGreen: 0xFF4ADE80,
    AppColorToken.vpGreenLight: 0xFF1A3A2A,
    AppColorToken.vpInputBg: 0xFF2A2D35,
    AppColorToken.vpDivider: 0xFF3A3D45,
    AppColorToken.gray50: 0x1A2B2B2B,
    AppColorToken.iconOrange: 0xFFFDBA74,
    AppColorToken.walletGreen: 0xFF4ADE80,
    AppColorToken.walletGreenDark: 0xFF22C55E,
    AppColorToken.walletGreenLight: 0xFF86EFAC,
    AppColorToken.walletRed: 0xFFFFA0A0,
    AppColorToken.walletGreenBg: 0xFF1A3A2A,
    AppColorToken.walletRedBg: 0xFF3A1A1A,
    AppColorToken.walletOrangeBg: 0xFF3A2A1A,
    AppColorToken.walletMintBg: 0xFF1A3A2A,
    AppColorToken.walletTealBg: 0xFF1A2A3A,
    AppColorToken.walletPurpleBg: 0xFF2A1A3A,
    AppColorToken.walletYellowBg: 0xFF3A3A1A,
    AppColorToken.walletAmberBg: 0xFF3A2A1A,
    AppColorToken.walletAmber: 0xFFFBBF24,
    AppColorToken.walletOrange: 0xFFFB923C,
    AppColorToken.walletBrown: 0xFFD97706,
    AppColorToken.walletTeal: 0xFF34D399,
    AppColorToken.walletTealDark: 0xFF2DD4BF,
    AppColorToken.walletPurple: 0xFFA78BFA,
    AppColorToken.walletVisaBg: 0xFF1E293B,
    AppColorToken.walletMastercardBg: 0xFFE11D48,
    AppColorToken.walletBankBgStart: 0xFFF97316,
    AppColorToken.walletBankBgEnd: 0xFFEA580C,
  },
);
