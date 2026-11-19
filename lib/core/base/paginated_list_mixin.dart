import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/models/page_meta.dart';
import 'package:vorapicks/core/models/paginated_result.dart';

mixin PaginatedListMixin<T, S> on StateNotifier<S> {
  Future<PaginatedResult<T>?> fetchPage(int page);

  List<T> getPageItems(S state);

  PageMeta? getPageMeta(S state);

  S updateState(
    S state, {
    List<T>? items,
    PageMeta? meta,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
  });

  Future<void> loadFirstPage() async {
    state = updateState(
      state,
      isLoading: true,
      isLoadingMore: false,
      error: null,
    );

    final result = await fetchPage(1);
    if (result == null) {
      state = updateState(state, isLoading: false, error: 'Failed to load');
      return;
    }

    state = updateState(
      state,
      items: result.items,
      meta: result.meta,
      isLoading: false,
      isLoadingMore: false,
      error: null,
    );
  }

  Future<void> loadNextPage() async {
    final meta = getPageMeta(state);
    if (meta == null || !meta.hasMore) {
      return;
    }

    state = updateState(state, isLoadingMore: true, error: null);

    final result = await fetchPage(meta.nextPage);
    if (result == null) {
      state = updateState(
        state,
        isLoadingMore: false,
        error: 'Failed to load more',
      );
      return;
    }

    final allItems = [...getPageItems(state), ...result.items];
    state = updateState(
      state,
      items: allItems,
      meta: result.meta,
      isLoadingMore: false,
      error: null,
    );
  }
}
