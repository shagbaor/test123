import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';

class WalletSkeleton extends ConsumerWidget {
  const WalletSkeleton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBuyer = ref.watch(currentRoleProvider) == UserRole.buyer;

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        // Header skeleton
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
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
              const Gap(12),
              AppShimmer(
                child: Container(
                  width: 150,
                  height: 24,
                  decoration: BoxDecoration(
                    color: context.colors.vpLightGrey,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(20),
        // Balance card skeleton
        AppShimmer(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            height: 180,
            decoration: BoxDecoration(
              color: context.colors.vpLightGrey,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
        if (isBuyer) ...[
          const Gap(16),
          // Stats skeleton
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: AppShimmer(
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: AppShimmer(
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: context.colors.vpLightGrey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Gap(20),
          // Tabs skeleton
          AppShimmer(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              height: 44,
              decoration: BoxDecoration(
                color: context.colors.vpLightGrey,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
          const Gap(20),
        ],
        // Transactions skeleton
        ...List.generate(
          4,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: AppShimmer(
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
