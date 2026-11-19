import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SellerEarningsCard extends StatelessWidget {
  const SellerEarningsCard({
    super.key,
    this.amount = '₦0.00',
    this.onWithdraw,
    this.onViewHistory,
  });

  final String amount;
  final VoidCallback? onWithdraw;
  final VoidCallback? onViewHistory;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.colors.vpGreen,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Today's Earnings",
                style: context.regular14.copyWith(
                  color: context.colors.vpWhite.withValues(alpha: 0.85),
                ),
              ),
              InkWell(
                onTap: onViewHistory,
                child: Text(
                  'View History',
                  style: context.regular12.copyWith(
                    color: context.colors.vpWhite.withValues(alpha: 0.85),
                    decoration: TextDecoration.underline,
                    decorationColor: context.colors.vpWhite.withValues(alpha: 0.85),
                  ),
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                amount,
                style: context.semiBold32.copyWith(
                  color: context.colors.vpWhite,
                  fontWeight: FontWeight.w700,
                  fontSize: 32,
                ),
              ),
              InkWell(
                onTap: onWithdraw,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  decoration: BoxDecoration(
                    color: context.colors.vpWhite,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Withdraw',
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
