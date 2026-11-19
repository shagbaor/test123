// ignore_for_file: one_member_abstracts

import 'package:vorapicks/core/services/api/api_response.dart';

abstract class SettingsRepository {
  Future<ApiResponse<List<String>>> getItems();
}
