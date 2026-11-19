import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/profile/models/profile_state.dart';

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    required this.item,
    this.onTap,
    super.key,
  });

  final ProfileMenuItem item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: context.colors.vpWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.colors.vpDivider,
            strokeAlign: 1,
            width: .8,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: item.iconBackgroundColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                color: item.iconColor,
                size: 22,
              ),
            ),
            const Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpTextColor,
                      fontSize: 14,
                    ),
                  ),
                  const Gap(2),
                  Text(
                    item.subtitle,
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                  ),
                ],
              ),
            ),
            // Badge or chevron
            if (item.badge != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: context.colors.vpRed,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  item.badge!,
                  style: context.regular12.copyWith(
                    color: context.colors.vpWhite,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            else
              Icon(
                PhosphorIcons.caretRight(),
                color: context.colors.vpMuteText,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
