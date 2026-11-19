import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/wallet/models/wallet_state.dart';
import 'package:vorapicks/features/wallet/repo/wallet_repo.dart';

final walletProvider = StateNotifierProvider<WalletNotifier, WalletState>((
  ref,
) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return WalletNotifier(locator<WalletRepository>(), ref);
});

class WalletNotifier extends AuthBoundNotifier<WalletState> {
  WalletNotifier(this._repo, Ref ref) : super(ref, const WalletState()) {
    initialize();
  }

  final WalletRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getWalletData();
    if (!mounted) return;
    final wallet = result.data;
    if (wallet != null) {
      state = state.copyWith(
        isLoading: false,
        balance: wallet.balance,
        totalAdded: wallet.totalAdded,
        totalSpent: wallet.totalSpent,
        topUpCount: wallet.topUpCount,
        orderCount: wallet.orderCount,
        transactions: wallet.transactions,
        splitHistoryCount: wallet.splitHistoryCount,
      );
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message,
      );
    }
  }

  void setActiveTab(WalletTab tab) {
    state = state.copyWith(activeTab: tab);
  }

  void setActiveFilter(TransactionFilter filter) {
    state = state.copyWith(activeFilter: filter);
  }
}
