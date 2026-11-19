import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context.extensions.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    this.icon,
    this.iconColor,
    this.title = 'No Data Available',
    this.subtitle = 'There is currently no data to display.',
    this.size = 64,
  });

  final IconData? icon;
  final Color? iconColor;
  final String title;
  final String subtitle;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon ?? PhosphorIcons.folderOpen(PhosphorIconsStyle.duotone),
              size: size,
              color: iconColor ?? context.colors.vpMuteText,
            ),
            const Gap(16),
            Text(
              title,
              style: context.textLgBold?.copyWith(
                color: context.colors.vpTextColor,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(8),
            Text(
              subtitle,
              style: context.textSmRegular?.copyWith(
                color: context.colors.vpMuteText,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
