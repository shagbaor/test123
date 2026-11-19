import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/orders/models/order_placement_result.dart';
import 'package:vorapicks/features/orders/models/shopping_request.dart';
import 'package:vorapicks/features/orders/models/user_order.dart';

abstract class OrdersRepository {
  Future<ApiResponse<OrderPlacementResult>> getOrderDetails({
    required String orderId,
    required UserRole role,
  });

  Future<ApiResponse<List<UserOrder>>> getUserOrders();

  Future<ApiResponse<UserOrder>> getOrderById({required String orderId});

  Future<ApiResponse<void>> submitShoppingRequest(ShoppingRequest request);

  Future<ApiResponse<void>> confirmDelivery({required String orderId});

  Future<ApiResponse<void>> submitOrderReview({
    required String orderId,
    required int rating,
    required String comment,
  });
}
