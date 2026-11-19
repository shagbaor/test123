import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';
import 'package:vorapicks/features/wallet/presentation/providers/wallet_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/transaction_tile.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/wallet_balance_card.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/wallet_filter_chips.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/wallet_skeleton.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/wallet_stats_row.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/wallet_tabs.dart';

@RoutePage()
class WalletPage extends ConsumerWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentRoleProvider);
    final state = ref.watch(walletProvider);
    final transactions = state.filteredTransactions;
    final isBuyer = role == UserRole.buyer;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: state.isLoading
            ? const WalletSkeleton()
            : Column(
                children: [
                  const Gap(55),
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        const AppBackButton(),
                        const Gap(12),
                        Text(
                          'Vorapicks Wallet',
                          style: context.semiBold20.copyWith(
                            color: context.colors.vpTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Scrollable content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 20),
                      child: Column(
                        children: [
                          // Balance card
                          const WalletBalanceCard(),
                          const Gap(16),
                          if (isBuyer) ...[
                            const WalletStatsRow(),
                            const Gap(20),
                            const WalletTabs(),
                            const Gap(20),
                          ],
                          // Transactions section header
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'Transactions',
                                  style: context.semiBold16.copyWith(
                                    color: context.colors.vpTextColor,
                                  ),
                                ),
                                const Spacer(),
                                const WalletFilterChips(),
                              ],
                            ),
                          ),
                          const Gap(12),
                          // Transaction list
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                            ),
                            itemCount: transactions.length,
                            separatorBuilder: (_, _) => const Gap(10),
                            itemBuilder: (context, index) {
                              return TransactionTile(
                                transaction: transactions[index],
                              );
                            },
                          ),
                          const Gap(24),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
