import 'package:vorapicks/features/cart/models/cart_model.dart';

class CartState {
  const CartState({
    this.cart,
    this.isLoading = false,
    this.isUpdating = false,
    this.isApplyingCoupon = false,
    this.couponCode = '',
    this.couponError,
    this.error,
  });

  final Cart? cart;
  final bool isLoading;
  final bool isUpdating;
  final bool isApplyingCoupon;
  final String couponCode;
  final String? couponError;
  final String? error;

  CartState copyWith({
    Cart? cart,
    bool? isLoading,
    bool? isUpdating,
    bool? isApplyingCoupon,
    String? couponCode,
    Object? couponError = _couponErrorSentinel,
    Object? error = _errorSentinel,
  }) => CartState(
    cart: cart ?? this.cart,
    isLoading: isLoading ?? this.isLoading,
    isUpdating: isUpdating ?? this.isUpdating,
    isApplyingCoupon: isApplyingCoupon ?? this.isApplyingCoupon,
    couponCode: couponCode ?? this.couponCode,
    couponError: identical(couponError, _couponErrorSentinel)
        ? this.couponError
        : couponError as String?,
    error: identical(error, _errorSentinel) ? this.error : error as String?,
  );
}

const _couponErrorSentinel = Object();
const _errorSentinel = Object();
