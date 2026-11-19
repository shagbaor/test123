import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/features/orders/models/personal_request_detail_state.dart';

final AutoDisposeStateNotifierProvider<
  PersonalRequestDetailNotifier,
  PersonalRequestDetailState
> personalRequestDetailProvider = StateNotifierProvider.autoDispose<
  PersonalRequestDetailNotifier,
  PersonalRequestDetailState
>((ref) {
  return PersonalRequestDetailNotifier();
});

class PersonalRequestDetailNotifier extends StateNotifier<PersonalRequestDetailState> {
  PersonalRequestDetailNotifier() : super(const PersonalRequestDetailState());

  Future<void> load() async {
    state = state.copyWith(isLoading: true, error: null);
    state = state.copyWith(isLoading: false);
  }

  Future<void> refresh() => load();
}
