import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vorapicks/core/base/paginated_list_mixin.dart';
import 'package:vorapicks/core/models/page_meta.dart';
import 'package:vorapicks/core/models/paginated_result.dart';

class TestState {
  const TestState({
    this.items = const [],
    this.meta,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
  });

  final List<int> items;
  final PageMeta? meta;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;

  TestState copyWith({
    List<int>? items,
    PageMeta? meta,
    bool? isLoading,
    bool? isLoadingMore,
    String? error,
  }) {
    return TestState(
      items: items ?? this.items,
      meta: meta ?? this.meta,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: error,
    );
  }
}

class TestNotifier extends StateNotifier<TestState>
    with PaginatedListMixin<int, TestState> {
  TestNotifier() : super(const TestState());

  bool shouldFail = false;

  @override
  Future<PaginatedResult<int>?> fetchPage(int page) async {
    if (shouldFail) {
      return null;
    }

    return PaginatedResult(
      items: [page * 10, page * 10 + 1],
      meta: PageMeta(page: page, totalPages: 2),
    );
  }

  @override
  List<int> getPageItems(TestState state) => state.items;

  @override
  PageMeta? getPageMeta(TestState state) => state.meta;

  @override
  TestState updateState(
    TestState state, {
    List<int>? items,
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
}

void main() {
  group('PaginatedListMixin', () {
    test('loads the first page', () async {
      final notifier = TestNotifier();
      await notifier.loadFirstPage();
      expect(notifier.state.items, [10, 11]);
      expect(notifier.state.meta?.page, 1);
    });

    test('loads the next page', () async {
      final notifier = TestNotifier();
      await notifier.loadFirstPage();
      await notifier.loadNextPage();
      expect(notifier.state.items, [10, 11, 20, 21]);
    });

    test('records error when a page fails', () async {
      final notifier = TestNotifier()..shouldFail = true;
      await notifier.loadFirstPage();
      expect(notifier.state.error, 'Failed to load');
    });
  });
}
