import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/core/base/cancellable_notifier.dart';
import 'package:vorapicks/core/base/paginated_list_mixin.dart';
import 'package:vorapicks/core/models/page_meta.dart';
import 'package:vorapicks/core/models/paginated_result.dart';
import 'package:vorapicks/features/activity_feed/models/activity_feed_state.dart';
import 'package:vorapicks/features/activity_feed/models/activity_item.dart';
import 'package:vorapicks/features/activity_feed/repo/activity_feed_repo.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';

final activityFeedProvider =
    StateNotifierProvider<ActivityFeedNotifier, ActivityFeedState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return ActivityFeedNotifier(locator<ActivityFeedRepository>(), ref);
    });

class ActivityFeedNotifier extends AuthBoundNotifier<ActivityFeedState>
    with
        CancellableNotifier<ActivityFeedState>,
        PaginatedListMixin<ActivityItem, ActivityFeedState> {
  ActivityFeedNotifier(this._repo, Ref ref)
    : super(ref, const ActivityFeedState()) {
    initialize();
  }

  final ActivityFeedRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await refresh();
  }

  @override
  Future<PaginatedResult<ActivityItem>?> fetchPage(int page) async {
    final result = await _repo.getItems(
      page: page,
      query: state.query,
      cancelToken: cancelToken,
    );
    if (result.failure || result.data == null) {
      return null;
    }

    return result.data!;
  }

  @override
  List<ActivityItem> getPageItems(ActivityFeedState state) => state.items;

  @override
  PageMeta? getPageMeta(ActivityFeedState state) => state.meta;

  @override
  ActivityFeedState updateState(
    ActivityFeedState state, {
    List<ActivityItem>? items,
    PageMeta? meta,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
  }) {
    return state.copyWith(
      items: items,
      meta: meta,
      isLoading: isLoading,
      isLoadingMore: isLoadingMore,
      error: error,
    );
  }

  Future<void> refresh() async {
    resetCancelToken();
    state = state.copyWith(items: const [], meta: null);
    await loadFirstPage();
  }

  Future<void> loadMore() async {
    await loadNextPage();
  }

  Future<void> search(String query) async {
    resetCancelToken('Search replaced by a newer query');
    state = state.copyWith(
      query: query,
      items: const [],
      meta: null,
      error: null,
    );
    await loadFirstPage();
  }
}
