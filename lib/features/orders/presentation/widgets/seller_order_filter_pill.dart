import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SellerOrderFilterPill extends StatelessWidget {
  const SellerOrderFilterPill({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.vpGreen : context.colors.vpInputBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: context.semiBold16.copyWith(
                color: isSelected ? context.colors.vpWhite : context.colors.vpMuteText,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            if (count > 0) ...[
              const Gap(6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isSelected
                      ? context.colors.vpWhite.withValues(alpha: 0.25)
                      : context.colors.vpWhite,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$count',
                  style: context.semiBold16.copyWith(
                    color: isSelected ? context.colors.vpWhite : context.colors.vpMuteText,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
