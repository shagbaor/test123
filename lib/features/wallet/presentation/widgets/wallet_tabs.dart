import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/wallet/models/wallet_state.dart';
import 'package:vorapicks/features/wallet/presentation/providers/wallet_notifier.dart';

class WalletTabs extends ConsumerWidget {
  const WalletTabs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(walletProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        height: 44,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: context.colors.vpLightGrey,
          borderRadius: BorderRadius.circular(18),
        ),
        child: TabBar(
          onTap: (index) {
            final tab = index == 0
                ? WalletTab.walletHistory
                : WalletTab.splitHistory;
            ref.read(walletProvider.notifier).setActiveTab(tab);
          },
          indicator: BoxDecoration(
            color: context.colors.vpWhite,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          splashBorderRadius: BorderRadius.circular(18),
          dividerColor: Colors.transparent,
          labelColor: context.colors.vpTextColor,
          unselectedLabelColor: context.colors.vpMuteText,
          labelStyle: context.medium16.copyWith(fontSize: 14),
          unselectedLabelStyle: context.medium16.copyWith(fontSize: 14),
          tabs: [
            const Tab(text: 'Wallet History'),
            Tab(
              child: Badge(
                isLabelVisible: state.splitHistoryCount > 0,
                label: Text(state.splitHistoryCount.toString()),
                backgroundColor: context.colors.vpGreen,
                alignment: Alignment.topRight,
                offset: const Offset(15, -4),
                child: const Text('Split History'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
