import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';

class BuyerDashboardLoadingSkeleton extends StatelessWidget {
  const BuyerDashboardLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const Gap(16),
          ShimmerBox(
            width: MediaQuery.sizeOf(context).width * 0.9,
            height: 50,
          ),
          const Gap(16),
          const ShimmerBox(width: double.infinity, height: 52, borderRadius: 100),
          const Gap(24),
          const ShimmerBox(width: double.infinity, height: 84),
          const Gap(24),
          const ShimmerBox(width: double.infinity, height: 80, borderRadius: 16),
          const Gap(24),
          Row(
            children: [
              Expanded(
                child: ShimmerBox(
                  width: (MediaQuery.sizeOf(context).width - 40) / 2,
                  height: 220,
                  borderRadius: 12,
                ),
              ),
              const Gap(12),
              Expanded(
                child: ShimmerBox(
                  width: (MediaQuery.sizeOf(context).width - 40) / 2,
                  height: 220,
                  borderRadius: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
