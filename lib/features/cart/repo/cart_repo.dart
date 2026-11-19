import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/cart/models/cart_model.dart';

abstract class CartRepository {
  Future<ApiResponse<Cart>> getCart();
  Future<ApiResponse<Cart>> updateQuantity({
    required String cartItemId,
    required int quantity,
  });
  Future<ApiResponse<Cart>> removeItem({required String cartItemId});
  Future<ApiResponse<Cart>> applyCoupon({required String code});
}
