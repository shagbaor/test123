import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class RiderCredentialCard extends StatelessWidget {
  const RiderCredentialCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.isUploaded = false,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final bool isUploaded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colors.vpGreenLight
              : context.colors.vpWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? context.colors.vpGreen
                : context.colors.vpStroke,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.vpGreen.withValues(alpha: 0.2)
                    : context.colors.vpInputBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 22,
                color: isSelected
                    ? context.colors.vpGreen
                    : context.colors.vpIconColor,
              ),
            ),
            const Gap(14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpTextColor,
                      fontSize: 15,
                    ),
                  ),
                  const Gap(2),
                  Text(
                    subtitle,
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                  ),
                ],
              ),
            ),
            if (isUploaded)
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: context.colors.vpGreen,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  PhosphorIcons.check(),
                  size: 14,
                  color: context.colors.vpWhite,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
