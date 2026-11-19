import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';

class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      children: [
        // Header skeleton
        Row(
          children: [
            AppShimmer(
              child: Container(
                width: 150,
                height: 32,
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const Spacer(),
            AppShimmer(
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const Gap(8),
            AppShimmer(
              child: Container(
                width: 80,
                height: 40,
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
          ],
        ),
        const Gap(20),
        // Profile header skeleton
        Row(
          children: [
            AppShimmer(
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppShimmer(
                    child: Container(
                      width: 160,
                      height: 20,
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const Gap(8),
                  AppShimmer(
                    child: Container(
                      width: 200,
                      height: 16,
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const Gap(20),
        // Banner skeleton
        AppShimmer(
          child: Container(
            width: double.infinity,
            height: 72,
            decoration: BoxDecoration(
              color: context.colors.vpLightGrey,
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
        const Gap(16),
        // Menu items skeleton
        ...List.generate(
          6,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: AppShimmer(
              child: Container(
                width: double.infinity,
                height: 72,
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
