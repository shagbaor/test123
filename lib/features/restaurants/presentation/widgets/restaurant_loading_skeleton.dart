import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';

class RestaurantLoadingSkeleton extends StatelessWidget {
  const RestaurantLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Column(
        children: [
          ShimmerBox(
            width: MediaQuery.sizeOf(context).width,
            height: 280,
            borderRadius: 0,
          ),
          const Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBox(
                  width: MediaQuery.sizeOf(context).width * 0.6,
                  height: 24,
                ),
                const Gap(8),
                ShimmerBox(
                  width: MediaQuery.sizeOf(context).width * 0.4,
                  height: 16,
                ),
                const Gap(20),
                const ShimmerBox(width: double.infinity, height: 44),
                const Gap(16),
                ...List.generate(
                  3,
                  (_) => const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: ShimmerBox(width: double.infinity, height: 80),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
