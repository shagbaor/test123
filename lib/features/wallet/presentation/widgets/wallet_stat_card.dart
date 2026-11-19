import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class WalletStatCard extends StatelessWidget {
  const WalletStatCard({
    required this.icon,
    required this.iconBackgroundColor,
    required this.iconColor,
    required this.label,
    required this.amount,
    required this.subtitle,
    super.key,
  });

  final IconData icon;
  final Color iconBackgroundColor;
  final Color iconColor;
  final String label;
  final String amount;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: iconBackgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 16),
              const Gap(8),
              Text(
                label,
                style: context.regular12.copyWith(
                  fontWeight: .w600,
                ),
              ),
            ],
          ),
          const Gap(8),
          Text(
            amount,
            style: context.semiBold24.copyWith(
              color: context.colors.vpTextColor,
            ),
          ),
          const Gap(8),
          Text(
            subtitle,
            style: context.regular12.copyWith(
              color: context.colors.vpMuteText,
            ),
          ),
        ],
      ),
    );
  }
}
