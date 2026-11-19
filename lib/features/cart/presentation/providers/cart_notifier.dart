import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/core/base/auth_bound_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/cart/models/cart_state.dart';
import 'package:vorapicks/features/cart/repo/cart_repo.dart';

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  ref.watch(appAuthStateProvider.select((value) => value.status));
  return CartNotifier(locator<CartRepository>(), ref);
});

class CartNotifier extends AuthBoundNotifier<CartState> {
  CartNotifier(this._repo, Ref ref) : super(ref, const CartState()) {
    initialize();
  }

  final CartRepository _repo;

  @override
  Future<void> onAuthenticated() async {
    await loadCart();
  }

  Future<void> loadCart() async {
    state = state.copyWith(isLoading: true, error: null);
    final result = await _repo.getCart();
    state = state.copyWith(
      isLoading: false,
      cart: result.data,
      error: result.error?.message,
    );
  }

  Future<void> updateQuantity(String cartItemId, int delta) async {
    final cart = state.cart;
    if (cart == null) return;

    final item = cart.items.where((i) => i.id == cartItemId).firstOrNull;
    if (item == null) return;

    final newQty = item.quantity + delta;
    if (newQty < 1) return;

    state = state.copyWith(isUpdating: true);
    final result = await _repo.updateQuantity(
      cartItemId: cartItemId,
      quantity: newQty,
    );
    state = state.copyWith(
      isUpdating: false,
      cart: result.data,
      error: result.error?.message,
    );
  }

  Future<void> removeItem(String cartItemId) async {
    state = state.copyWith(isUpdating: true);
    final result = await _repo.removeItem(cartItemId: cartItemId);
    state = state.copyWith(
      isUpdating: false,
      cart: result.data,
      error: result.error?.message,
    );
  }

  void updateCouponCode(String code) {
    state = state.copyWith(couponCode: code, couponError: null);
  }

  Future<void> applyCoupon() async {
    final code = state.couponCode.trim();
    if (code.isEmpty) return;

    state = state.copyWith(isApplyingCoupon: true, couponError: null);
    final result = await _repo.applyCoupon(code: code);
    if (result.success) {
      state = state.copyWith(
        isApplyingCoupon: false,
        cart: result.data,
        couponCode: '',
      );
    } else {
      state = state.copyWith(
        isApplyingCoupon: false,
        couponError: result.error?.message ?? 'Invalid coupon code',
      );
    }
  }

  Future<void> refresh() async {
    await loadCart();
  }
}
