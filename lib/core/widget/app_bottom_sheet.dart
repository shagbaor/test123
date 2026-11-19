import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/theme/app_colors.dart';
import 'package:vorapicks/core/theme/app_typography.dart';
import 'package:vorapicks/core/widget/app_button.dart';

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({
    required this.child,
    this.title,
    super.key,
    this.footer,
    this.trailing,
    this.padding,
    this.automaticallyImplyFooter = false,
    this.footerAction,
    this.footerText,
    this.decoration,
  });

  final String? title;
  final Widget child;
  final Widget? footer;
  final Widget? trailing;
  final EdgeInsetsGeometry? padding;
  final bool automaticallyImplyFooter;
  final VoidCallback? footerAction;
  final String? footerText;
  final BoxDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<AppColors>() ??
        AppColors.resolve(Theme.of(context).brightness);
    final typography = AppTypography.resolve();
    final bottomPadding = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomPadding),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.9 - bottomPadding,
        ),
        decoration:
            decoration ??
            BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [colors.vpGrey, colors.vpWhite],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(28),
              ),
            ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Gap(10),
            Container(
              width: 72,
              height: 5,
              decoration: BoxDecoration(
                color: colors.vpGray100,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const Gap(20),
            if (title != null || trailing != null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(child: Text(title!, style: typography.medium18)),
                    // ignore: use_null_aware_elements
                    if (trailing != null) trailing!,
                  ],
                ),
              ),
            Flexible(
              child: SingleChildScrollView(
                padding: padding ?? const EdgeInsets.all(20),
                child: child,
              ),
            ),
            if (footer != null || automaticallyImplyFooter)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child:
                    footer ??
                    AppButton(
                      onPressed: footerAction,
                      text: footerText ?? 'Done',
                    ),
              ),
          ],
        ),
      ),
    );
  }
}
