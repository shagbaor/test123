enum UserRole {
  buyer,
  seller,
  rider;

  String get displayName {
    switch (this) {
      case UserRole.buyer:
        return 'Buyer';
      case UserRole.seller:
        return 'Seller';
      case UserRole.rider:
        return 'Rider';
    }
  }

  String get description {
    switch (this) {
      case UserRole.buyer:
        return 'Order food from your favorite restaurants';
      case UserRole.seller:
        return 'Manage your restaurant and grow your business';
      case UserRole.rider:
        return 'Earn money delivering orders on your schedule';
    }
  }
}
