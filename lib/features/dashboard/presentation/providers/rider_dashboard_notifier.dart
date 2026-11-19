import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/dashboard/models/rider_dashboard_state.dart';
import 'package:vorapicks/features/dashboard/models/rider_job_tab.dart';
import 'package:vorapicks/features/dashboard/repo/dashboard_repo.dart';

final riderDashboardProvider = StateNotifierProvider.autoDispose<
    RiderDashboardNotifier, RiderDashboardState>((ref) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return RiderDashboardNotifier(locator<DashboardRepository>(), ref);
});

class RiderDashboardNotifier extends AuthBoundNotifier<RiderDashboardState> {
  RiderDashboardNotifier(this._repo, Ref ref)
      : super(ref, const RiderDashboardState()) {
    initialize();
  }

  final DashboardRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  Future<void> refresh() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getRiderDashboardData();
    if (result.data != null) {
      state = result.data!.copyWith(isLoading: false);
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message ?? 'Failed to load rider dashboard',
      );
    }
  }

  void selectTab(RiderJobTab tab) {
    state = state.copyWith(selectedTab: tab);
  }

  void acceptJob(String jobId) {
    final jobIndex = state.availableJobs.indexWhere((j) => j.id == jobId);
    if (jobIndex == -1) return;

    final acceptedJob =
        state.availableJobs[jobIndex].copyWith(status: 'accepted');
    final updatedAvailable = List.of(state.availableJobs)..removeAt(jobIndex);
    final updatedDeliveries = [acceptedJob, ...state.myDeliveries];

    state = state.copyWith(
      availableJobs: updatedAvailable,
      myDeliveries: updatedDeliveries,
    );
  }

  void declineJob(String jobId) {
    final updatedAvailable =
        state.availableJobs.where((j) => j.id != jobId).toList();
    state = state.copyWith(availableJobs: updatedAvailable);
  }
}
