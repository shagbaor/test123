import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';

import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/notes_board/models/notes_board_state.dart';
import 'package:vorapicks/features/notes_board/repo/notes_board_repo.dart';

final notesBoardProvider =
    StateNotifierProvider<NotesBoardNotifier, NotesBoardState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return NotesBoardNotifier(locator<NotesBoardRepository>(), ref);
    });

class NotesBoardNotifier extends AuthBoundNotifier<NotesBoardState> {
  NotesBoardNotifier(this._repo, Ref ref)
    : super(ref, const NotesBoardState()) {
    initialize();
  }

  final NotesBoardRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await load();
  }

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getAll();
    state = state.copyWith(
      isLoading: false,
      items: result.data ?? const [],
      error: result.error?.message,
    );
  }
}
