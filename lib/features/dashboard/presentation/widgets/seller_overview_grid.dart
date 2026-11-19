import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class SellerOverviewGrid extends StatelessWidget {
  const SellerOverviewGrid({
    super.key,
    this.todaysOrders = 0,
    this.pendingOrders = 0,
    this.completedOrders = 0,
    this.cancelledOrders = 0,
  });

  final int todaysOrders;
  final int pendingOrders;
  final int completedOrders;
  final int cancelledOrders;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Today's Overview",
          style: context.semiBold16.copyWith(
            color: context.colors.vpTextColor,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Gap(16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1.25,
          children: [
            _StatCard(
              value: '$todaysOrders',
              label: "Today's Orders",
            ),
            _StatCard(
              value: '$pendingOrders',
              label: 'Pending Orders',
            ),
            _StatCard(
              value: '$completedOrders',
              label: 'Completed Orders',
            ),
            _StatCard(
              value: '$cancelledOrders',
              label: 'Cancelled Orders',
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: context.colors.vpGreenLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  PhosphorIcons.currencyDollar(),
                  color: context.colors.vpGreen,
                  size: 20,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: context.colors.vpGreenLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '0%',
                  style: context.semiBold16.copyWith(
                    color: context.colors.vpGreen,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: context.semiBold24.copyWith(
                  color: context.colors.vpTextColor,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(2),
              Text(
                label,
                style: context.regular12.copyWith(
                  color: context.colors.vpMuteText,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
