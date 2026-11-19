import 'package:flutter/material.dart';
import 'package:vorapicks/core/theme/app_colors.dart';
import 'package:vorapicks/core/theme/app_typography.dart';

extension ThemeContextExtension on BuildContext {
  /// Returns the current [ThemeData] from the context.
  ThemeData get theme => Theme.of(this);
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;
  AppTextStyles get typography => AppTypography.resolve();

  /// XS sizes
  TextStyle? get textXsMedium => typography.regular12;

  /// SM sizes
  TextStyle? get textSmBold =>
      typography.regular12.copyWith(fontWeight: FontWeight.bold);
  TextStyle? get textSmMedium =>
      typography.regular12.copyWith(fontWeight: FontWeight.w500);
  TextStyle? get textSmRegular => typography.regular12;
  TextStyle? get textSmSemiBold =>
      typography.regular12.copyWith(fontWeight: FontWeight.w600);

  /// MD sizes
  TextStyle? get textMdRegular => typography.regular12;
  TextStyle? get textMdSemiBold =>
      typography.regular12.copyWith(fontWeight: FontWeight.w600);
  TextStyle? get textMdBold => typography.regular14;

  /// LG sizes
  TextStyle? get textLgRegular =>
      typography.medium16.copyWith(fontWeight: FontWeight.normal);
  TextStyle? get textLgMedium =>
      typography.medium16.copyWith(fontWeight: FontWeight.w500);
  TextStyle? get textLgSemiBold => typography.medium16;
  TextStyle? get textLgBold =>
      typography.medium16.copyWith(fontWeight: FontWeight.bold);

  /// XL Sizes
  TextStyle? get textXlBold =>
      typography.medium18.copyWith(fontWeight: FontWeight.bold);
  TextStyle? get textXlSemiBold => typography.medium18;

  /// XXL Sizes
  TextStyle? get textXXlBold => typography.medium20;
}

extension GradientsExt on BuildContext {
  BoxDecoration get bgGradient => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFEBF5FF), Color(0xFFFFFFFF)],
    ),
  );

  BoxDecoration get orangeGradient => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFFEF0E6), Color(0xFFFDDCC4)],
    ),
  );

  BoxDecoration get greenGradient => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFE0FADB), Color(0xFFC1F5B7)],
    ),
  );

  BoxDecoration get blueGradient => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFE0FFFD), Color(0xFFC2FFFB)],
    ),
  );

  BoxDecoration get redGradient => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFFFF1F2), Color(0xFFFECDD3)],
    ),
  );
}

extension ModalExt on BuildContext {
  Future<void> showBottomSheet({required Widget child}) {
    return showModalBottomSheet<void>(
      context: this,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => child,
    );
  }

  Future<T?> showBottomSheetResult<T>({required Widget child}) {
    return showModalBottomSheet<T>(
      context: this,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => child,
    );
  }
}
