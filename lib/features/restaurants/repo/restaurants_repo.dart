import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/restaurants/models/restaurant.dart';

abstract class RestaurantsRepository {
  Future<ApiResponse<Restaurant>> getRestaurant({required String restaurantId});
  Future<ApiResponse<List<Restaurant>>> getNearbyRestaurants();
}
