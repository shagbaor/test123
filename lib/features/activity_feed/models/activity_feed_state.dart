import 'package:vorapicks/core/models/page_meta.dart';
import 'package:vorapicks/features/activity_feed/models/activity_item.dart';

class ActivityFeedState {
  const ActivityFeedState({
    this.items = const [],
    this.meta,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.query = '',
  });

  final List<ActivityItem> items;
  final PageMeta? meta;
  final bool isLoading;
  final bool isLoadingMore;
  final String? error;
  final String query;

  ActivityFeedState copyWith({
    List<ActivityItem>? items,
    Object? meta = _metaSentinel,
    bool? isLoading,
    bool? isLoadingMore,
    Object? error = _errorSentinel,
    String? query,
  }) {
    return ActivityFeedState(
      items: items ?? this.items,
      meta: identical(meta, _metaSentinel) ? this.meta : meta as PageMeta?,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: identical(error, _errorSentinel) ? this.error : error as String?,
      query: query ?? this.query,
    );
  }
}

const _metaSentinel = Object();
const _errorSentinel = Object();
