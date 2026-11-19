import 'dart:async';

import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/models/page_meta.dart';
import 'package:vorapicks/core/models/paginated_result.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/activity_feed/models/activity_item.dart';
import 'package:vorapicks/features/activity_feed/repo/activity_feed_repo.dart';

@LazySingleton(as: ActivityFeedRepository)
class ActivityFeedRepositoryImpl
    with BaseRepository
    implements ActivityFeedRepository {
  @override
  Future<ApiResponse<PaginatedResult<ActivityItem>>> getItems({
    required int page,
    required String query,
    CancelToken? cancelToken,
  }) {
    return guard(() async {
      for (var step = 0; step < 5; step++) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        if (cancelToken?.isCancelled ?? false) {
          throw DioException(
            requestOptions: RequestOptions(path: '/template/activity-feed'),
            type: DioExceptionType.cancel,
            message: 'Query cancelled',
          );
        }
      }

      final allItems =
          List.generate(
            18,
            (index) => ActivityItem(
              id: 'item-$index',
              title: 'Template activity ${index + 1}',
              description:
                  'Sample paginated item for query '
                  '"${query.isEmpty ? 'all' : query}".',
            ),
          ).where((item) {
            if (query.isEmpty) {
              return true;
            }

            return item.title.toLowerCase().contains(query.toLowerCase());
          }).toList();

      final start = (page - 1) * 6;
      final end = (start + 6).clamp(0, allItems.length);
      final items = start >= allItems.length
          ? <ActivityItem>[]
          : allItems.sublist(start, end);

      return PaginatedResult<ActivityItem>(
        items: items,
        meta: PageMeta(
          page: page,
          totalPages: (allItems.length / 6).ceil().clamp(1, 999),
        ),
      );
    });
  }
}
