import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class BankDetailRow extends StatelessWidget {
  const BankDetailRow({
    required this.label,
    required this.value,
    required this.onCopy,
    super.key,
  });

  final String label;
  final String value;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: context.regular14.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
                const Gap(4),
                Text(
                  value,
                  style: context.semiBold16.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onCopy,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    PhosphorIcons.copy(),
                    size: 16,
                    color: context.colors.vpIconColor,
                  ),
                  const Gap(4),
                  Text(
                    'Copy',
                    style: context.medium16.copyWith(
                      fontSize: 14,
                      color: context.colors.vpIconColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
