// ignore_for_file: one_member_abstracts

import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/dashboard/models/rider_dashboard_state.dart';

abstract class DashboardRepository {
  Future<ApiResponse<List<String>>> getCards();
  Future<ApiResponse<RiderDashboardState>> getRiderDashboardData();
}
