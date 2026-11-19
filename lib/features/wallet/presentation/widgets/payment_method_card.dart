import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class PaymentMethodCard extends StatelessWidget {
  const PaymentMethodCard({
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    this.subtitle,
    super.key,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colors.walletGreenBg
              : context.colors.vpWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? context.colors.walletGreen
                : context.colors.vpDivider,
            width: .8,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 24, color: context.colors.vpTextColor),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.regular13.copyWith(
                      color: context.colors.vpTextColor,
                      fontWeight: .w500,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                width: 15,
                height: 15,
                decoration: BoxDecoration(
                  color: context.colors.walletGreen,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  PhosphorIcons.check(),
                  color: Colors.white,
                  size: 12,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
