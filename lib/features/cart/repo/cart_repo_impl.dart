import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/cart/models/cart_item.dart';
import 'package:vorapicks/features/cart/models/cart_model.dart';
import 'package:vorapicks/features/cart/models/coupon.dart';
import 'package:vorapicks/features/cart/repo/cart_repo.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl with BaseRepository implements CartRepository {
  final List<CartItem> _items = [
    const CartItem(
      id: 'ci-1',
      productId: 'p-1',
      vendorName: 'Green Valley Farm',
      productName: 'Fresh Tomatoes',
      productImage: 'assets/images/from_farm.png',
      unitPrice: Money(amount: 1500),
      quantity: 2,
    ),
    const CartItem(
      id: 'ci-2',
      productId: 'p-2',
      vendorName: 'Green Valley Farm',
      productName: 'Sweet Mangoes',
      productImage: 'assets/images/food_near_you.png',
      unitPrice: Money(amount: 3500),
      quantity: 1,
    ),
    const CartItem(
      id: 'ci-3',
      productId: 'p-3',
      vendorName: 'Happy Hens Farm',
      productName: 'Free Range Eggs',
      productImage: 'assets/images/vendor_placeholder.png',
      unitPrice: Money(amount: 4500),
      quantity: 1,
    ),
  ];

  Coupon? _appliedCoupon;

  @override
  Future<ApiResponse<Cart>> getCart() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      return _buildCart();
    });
  }

  @override
  Future<ApiResponse<Cart>> updateQuantity({
    required String cartItemId,
    required int quantity,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      final index = _items.indexWhere((i) => i.id == cartItemId);
      if (index == -1) throw Exception('Item not found');
      _items[index] = _items[index].copyWith(quantity: quantity);
      return _buildCart();
    });
  }

  @override
  Future<ApiResponse<Cart>> removeItem({required String cartItemId}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 200));
      _items.removeWhere((i) => i.id == cartItemId);
      return _buildCart();
    });
  }

  @override
  Future<ApiResponse<Cart>> applyCoupon({required String code}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (code.toUpperCase() == 'SAVE10') {
        _appliedCoupon = const Coupon(code: 'SAVE10', discountPercent: 10);
        return _buildCart();
      }
      throw Exception('Invalid coupon code');
    });
  }

  Cart _buildCart() {
    final subtotal = _items.fold(
      const Money(amount: 0),
      (sum, item) => sum + item.lineTotal,
    );
    const deliveryFee = Money(amount: 1000);
    const serviceFee = Money(amount: 250);

    var discount = const Money(amount: 0);
    if (_appliedCoupon != null && _appliedCoupon!.discountPercent != null) {
      discount = Money(
        amount: subtotal.amount * _appliedCoupon!.discountPercent! / 100,
      );
    }

    final total = subtotal + deliveryFee + serviceFee - discount;
    final itemCount = _items.fold<int>(0, (sum, item) => sum + item.quantity);

    return Cart(
      items: List.unmodifiable(_items),
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      serviceFee: serviceFee,
      total: total,
      itemCount: itemCount,
      appliedCoupon: _appliedCoupon,
    );
  }
}
