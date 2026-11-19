import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/base/base_repository.dart';
import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/orders/models/order_placement_result.dart';
import 'package:vorapicks/features/orders/models/shopping_request.dart';
import 'package:vorapicks/features/orders/models/user_order.dart';
import 'package:vorapicks/features/orders/repo/orders_repo.dart';
import 'package:vorapicks/gen/assets.gen.dart';

@LazySingleton(as: OrdersRepository)
class OrdersRepositoryImpl with BaseRepository implements OrdersRepository {
  @override
  Future<ApiResponse<OrderPlacementResult>> getOrderDetails({
    required String orderId,
    required UserRole role,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      // ponytail: endpoint switching by role — mock returns same data for all roles for now
      return OrderPlacementResult(orderId: orderId, status: 'placed');
    });
  }

  @override
  Future<ApiResponse<List<UserOrder>>> getUserOrders() {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      return [
        UserOrder(
          orderId: 'ORD-0391',
          date: 'Mar 26, 2026',
          participantId: 'seller_green_valley_farm',
          participantName: 'Green Valley Farm',
          itemCount: 3,
          status: 'Out for Delivery',
          statusStep: 5,
          totalSteps: 6,
          productImages: [
            Assets.images.tomato1.path,
            Assets
                .images
                .foodNearYou
                .path, // Let's use foodNearYou as mock fruit
            Assets.images.tomato2.path,
          ],
          price: 12.50,
          paymentStatus: 'Payment Secured',
          isPaymentSecured: true,
        ),
        UserOrder(
          orderId: 'ORD-2026',
          date: 'Mar 24, 2026',
          participantId: 'seller_fresh_market',
          participantName: 'Fresh Market',
          itemCount: 2,
          status: 'Delivered',
          statusStep: 6,
          totalSteps: 6,
          productImages: [
            Assets.images.tomato3.path,
            Assets.images.fromFarm.path,
          ],
          price: 15.10,
          paymentStatus: 'Payment Released',
          isPaymentSecured: false,
        ),
      ];
    });
  }

  @override
  Future<ApiResponse<UserOrder>> getOrderById({required String orderId}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      final orders = await getUserOrders();
      final order = orders.data?.where((o) => o.orderId == orderId).firstOrNull;
      return order ??
          UserOrder(
            orderId: orderId,
            date: 'Mar 26, 2026',
            participantId: 'seller_green_valley_farm',
            participantName: 'Green Valley Farm',
            itemCount: 3,
            status: 'Out for Delivery',
            statusStep: 5,
            totalSteps: 6,
            productImages: [
              Assets.images.tomato1.path,
              Assets.images.foodNearYou.path,
              Assets.images.tomato2.path,
            ],
            price: 12.50,
            paymentStatus: 'Payment Secured',
            isPaymentSecured: true,
          );
    });
  }

  @override
  Future<ApiResponse<void>> submitShoppingRequest(ShoppingRequest request) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 1000));
    });
  }

  @override
  Future<ApiResponse<void>> confirmDelivery({required String orderId}) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 600));
    });
  }

  @override
  Future<ApiResponse<void>> submitOrderReview({
    required String orderId,
    required int rating,
    required String comment,
  }) {
    return guard(() async {
      await Future<void>.delayed(const Duration(milliseconds: 800));
    });
  }
}
