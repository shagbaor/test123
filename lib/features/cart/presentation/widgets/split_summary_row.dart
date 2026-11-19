import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';

class SplitSummaryRow extends StatelessWidget {
  const SplitSummaryRow({
    required this.isInitiator,
    required this.name,
    required this.email,
    required this.amount,
    this.statusText,
    this.bgColor,
    this.textColor,
    super.key,
  });

  final bool isInitiator;
  final String name;
  final String email;
  final double amount;
  final String? statusText;
  final Color? bgColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: isInitiator
                ? context.colors.vpPrimary
                : (bgColor ?? context.colors.vpLightGrey),
            child: Text(
              isInitiator ? 'Me' : name.substring(0, 1).toUpperCase(),
              style: context.semiBold16.copyWith(
                fontSize: 13,
                color: isInitiator
                    ? context.colors.vpWhite
                    : (textColor ?? context.colors.vpTextColor),
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isInitiator ? '$name (Initiator)' : name,
                  style: context.semiBold16.copyWith(fontSize: 14),
                ),
                Text(
                  email,
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
              ],
            ),
          ),
          const Gap(10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount.naira,
                style: context.semiBold16.copyWith(fontSize: 14),
              ),
              if (statusText != null) ...[
                const Gap(2),
                Text(
                  statusText!,
                  style: context.regular12.copyWith(
                    color: Colors.amber.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
