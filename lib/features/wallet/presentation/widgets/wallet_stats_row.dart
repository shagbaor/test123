import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/features/wallet/presentation/providers/wallet_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/wallet_stat_card.dart';

class WalletStatsRow extends ConsumerWidget {
  const WalletStatsRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(walletProvider);
    final totalAdded = state.totalAdded;
    final totalSpent = state.totalSpent;
    final topUpCount = state.topUpCount;
    final orderCount = state.orderCount;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          // Total Added
          Expanded(
            child: WalletStatCard(
              icon: PhosphorIcons.arrowDown(),
              iconBackgroundColor: context.colors.walletGreenBg,
              iconColor: context.colors.walletGreen,
              label: 'Total Added',
              amount: totalAdded.naira,
              subtitle: '$topUpCount top-ups',
            ),
          ),
          const Gap(12),
          // Total Spent
          Expanded(
            child: WalletStatCard(
              icon: PhosphorIcons.arrowUp(),
              iconBackgroundColor: context.colors.walletRedBg,
              iconColor: context.colors.walletRed,
              label: 'Total Spent',
              amount: totalSpent.naira,
              subtitle: '$orderCount orders',
            ),
          ),
        ],
      ),
    );
  }
}
