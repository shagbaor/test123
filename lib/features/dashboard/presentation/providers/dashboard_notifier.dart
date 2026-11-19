import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/dashboard/models/dashboard_state.dart';
import 'package:vorapicks/features/dashboard/repo/dashboard_repo.dart';

final dashboardProvider =
    StateNotifierProvider<DashboardNotifier, DashboardState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return DashboardNotifier(locator<DashboardRepository>(), ref);
    });

class DashboardNotifier extends AuthBoundNotifier<DashboardState> {
  DashboardNotifier(this._repo, Ref ref) : super(ref, const DashboardState()) {
    initialize();
  }

  final DashboardRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    state = state.copyWith(isLoading: true);
    final result = await _repo.getCards();
    state = state.copyWith(isLoading: false, cards: result.data ?? const []);
  }
}
