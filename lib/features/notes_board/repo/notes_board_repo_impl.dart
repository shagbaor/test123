import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/notes_board/repo/notes_board_repo.dart';

@LazySingleton(as: NotesBoardRepository)
class NotesBoardRepositoryImpl
    with BaseRepository
    implements NotesBoardRepository {
  @override
  Future<ApiResponse<List<String>>> getAll() {
    return guard(() async => const ['Replace with real data source']);
  }
}
