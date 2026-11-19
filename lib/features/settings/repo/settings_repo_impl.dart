import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/settings/repo/settings_repo.dart';

@LazySingleton(as: SettingsRepository)
class SettingsRepositoryImpl with BaseRepository implements SettingsRepository {
  @override
  Future<ApiResponse<List<String>>> getItems() {
    return guard(() async => const <String>[]);
  }
}
