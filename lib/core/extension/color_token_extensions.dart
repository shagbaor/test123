import 'package:flutter/material.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/theme/color_tokens.dart';

extension ColorTokenExtension on BuildContext {
  Color colorFromToken(AppColorToken token) {
    return switch (token) {
      AppColorToken.vpPrimary => colors.vpPrimary,
      AppColorToken.vpSecondary => colors.vpSecondary,
      AppColorToken.vpAccent => colors.vpAccent,
      AppColorToken.vpGrey => colors.vpGrey,
      AppColorToken.vpWhite => colors.vpWhite,
      AppColorToken.vpTextColor => colors.vpTextColor,
      AppColorToken.vpMuteText => colors.vpMuteText,
      AppColorToken.vpIconColor => colors.vpIconColor,
      AppColorToken.vpStroke => colors.vpStroke,
      AppColorToken.vpGray100 => colors.vpGray100,
      AppColorToken.vpRed => colors.vpRed,
      AppColorToken.vpLightGrey => colors.vpLightGrey,
      AppColorToken.vpGreen => colors.vpGreen,
      AppColorToken.vpGreenLight => colors.vpGreenLight,
      AppColorToken.vpInputBg => colors.vpInputBg,
      AppColorToken.vpDivider => colors.vpDivider,
      AppColorToken.gray50 => colors.gray50,
      AppColorToken.iconOrange => colors.iconOrange,
      AppColorToken.walletGreen => colors.walletGreen,
      AppColorToken.walletGreenDark => colors.walletGreenDark,
      AppColorToken.walletGreenLight => colors.walletGreenLight,
      AppColorToken.walletRed => colors.walletRed,
      AppColorToken.walletGreenBg => colors.walletGreenBg,
      AppColorToken.walletRedBg => colors.walletRedBg,
      AppColorToken.walletOrangeBg => colors.walletOrangeBg,
      AppColorToken.walletMintBg => colors.walletMintBg,
      AppColorToken.walletTealBg => colors.walletTealBg,
      AppColorToken.walletPurpleBg => colors.walletPurpleBg,
      AppColorToken.walletYellowBg => colors.walletYellowBg,
      AppColorToken.walletAmberBg => colors.walletAmberBg,
      AppColorToken.walletAmber => colors.walletAmber,
      AppColorToken.walletOrange => colors.walletOrange,
      AppColorToken.walletBrown => colors.walletBrown,
      AppColorToken.walletTeal => colors.walletTeal,
      AppColorToken.walletTealDark => colors.walletTealDark,
      AppColorToken.walletPurple => colors.walletPurple,
      AppColorToken.walletVisaBg => colors.walletVisaBg,
      AppColorToken.walletMastercardBg => colors.walletMastercardBg,
      AppColorToken.walletBankBgStart => colors.walletBankBgStart,
      AppColorToken.walletBankBgEnd => colors.walletBankBgEnd,
    };
  }
}
