import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/wallet/models/wallet_state.dart';
import 'package:vorapicks/features/wallet/presentation/providers/wallet_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/wallet_filter_chip.dart';

class WalletFilterChips extends ConsumerWidget {
  const WalletFilterChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(walletProvider);
    final notifier = ref.read(walletProvider.notifier);

    return Container(
      height: 28,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: context.colors.vpLightGrey,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          WalletFilterChip(
            label: 'All',
            isActive: state.activeFilter == TransactionFilter.all,
            onTap: () => notifier.setActiveFilter(TransactionFilter.all),
          ),
          WalletFilterChip(
            label: 'Credit',
            isActive: state.activeFilter == TransactionFilter.credit,
            onTap: () => notifier.setActiveFilter(TransactionFilter.credit),
          ),
          WalletFilterChip(
            label: 'Debit',
            isActive: state.activeFilter == TransactionFilter.debit,
            onTap: () => notifier.setActiveFilter(TransactionFilter.debit),
          ),
        ],
      ),
    );
  }
}
