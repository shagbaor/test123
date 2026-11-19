import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class WithdrawalDetailRow extends StatelessWidget {
  const WithdrawalDetailRow({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: context.colors.walletGreenBg,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: context.colors.walletGreenDark,
            size: 18,
          ),
        ),
        const Gap(12),
        Text(
          label,
          style: context.regular14.copyWith(
            color: context.colors.vpMuteText,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: context.semiBold14.copyWith(
            color: context.colors.vpTextColor,
          ),
        ),
      ],
    );
  }
}

