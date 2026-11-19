import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/orders/models/personal_shopping_state.dart';
import 'package:vorapicks/features/orders/models/shopping_request.dart';
import 'package:vorapicks/features/orders/repo/orders_repo.dart';

final personalShoppingProvider =
    StateNotifierProvider<PersonalShoppingNotifier, PersonalShoppingState>((ref) {
      ref.watch(appAuthStateProvider.select((value) => value.status));
      return PersonalShoppingNotifier(locator<OrdersRepository>(), ref);
    });

class PersonalShoppingNotifier extends AuthBoundNotifier<PersonalShoppingState> {
  PersonalShoppingNotifier(this._repo, Ref ref) : super(ref, const PersonalShoppingState()) {
    initialize();
  }

  final OrdersRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    // No initialization fetching is needed for shopping requests
  }

  void reset() {
    state = const PersonalShoppingState();
  }

  Future<bool> submit({
    required String itemsDescription,
    required String deliveryTimeFrame,
    required double budget,
    String? additionalNotes,
  }) async {
    state = state.copyWith(isLoading: true, error: null, isSuccess: false);
    final request = ShoppingRequest(
      itemsDescription: itemsDescription,
      deliveryTimeFrame: deliveryTimeFrame,
      budget: budget,
      additionalNotes: additionalNotes,
    );
    final result = await _repo.submitShoppingRequest(request);
    if (!mounted) return false;
    if (result.success) {
      state = state.copyWith(isLoading: false, isSuccess: true);
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result.error?.message ?? 'An error occurred',
      );
      return false;
    }
  }
}
