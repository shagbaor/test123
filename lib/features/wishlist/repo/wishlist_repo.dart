// ignore_for_file: one_member_abstracts

import 'package:vorapicks/core/services/api/api_response.dart';
import 'package:vorapicks/features/catalog/models/product.dart';

abstract class WishlistRepository {
  Future<ApiResponse<List<Product>>> getWishlistProducts();
}
