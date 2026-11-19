// ignore_for_file: one_member_abstracts

import 'package:dio/dio.dart';
import 'package:vorapicks/core/models/paginated_result.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/activity_feed/models/activity_item.dart';

abstract class ActivityFeedRepository {
  Future<ApiResponse<PaginatedResult<ActivityItem>>> getItems({
    required int page,
    required String query,
    CancelToken? cancelToken,
  });
}
