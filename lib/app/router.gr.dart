// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [AccountSetupPage]
class AccountSetupRoute extends PageRouteInfo<void> {
  const AccountSetupRoute({List<PageRouteInfo>? children})
    : super(AccountSetupRoute.name, initialChildren: children);

  static const String name = 'AccountSetupRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AccountSetupPage();
    },
  );
}

/// generated route for
/// [ActivityFeedPage]
class ActivityFeedRoute extends PageRouteInfo<void> {
  const ActivityFeedRoute({List<PageRouteInfo>? children})
    : super(ActivityFeedRoute.name, initialChildren: children);

  static const String name = 'ActivityFeedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ActivityFeedPage();
    },
  );
}

/// generated route for
/// [AddMoneyAmountPage]
class AddMoneyAmountRoute extends PageRouteInfo<void> {
  const AddMoneyAmountRoute({List<PageRouteInfo>? children})
    : super(AddMoneyAmountRoute.name, initialChildren: children);

  static const String name = 'AddMoneyAmountRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddMoneyAmountPage();
    },
  );
}

/// generated route for
/// [AddMoneyBankTransferPage]
class AddMoneyBankTransferRoute extends PageRouteInfo<void> {
  const AddMoneyBankTransferRoute({List<PageRouteInfo>? children})
    : super(AddMoneyBankTransferRoute.name, initialChildren: children);

  static const String name = 'AddMoneyBankTransferRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddMoneyBankTransferPage();
    },
  );
}

/// generated route for
/// [AddMoneyPage]
class AddMoneyRoute extends PageRouteInfo<void> {
  const AddMoneyRoute({List<PageRouteInfo>? children})
    : super(AddMoneyRoute.name, initialChildren: children);

  static const String name = 'AddMoneyRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddMoneyPage();
    },
  );
}

/// generated route for
/// [AddMoneyProcessingPage]
class AddMoneyProcessingRoute extends PageRouteInfo<void> {
  const AddMoneyProcessingRoute({List<PageRouteInfo>? children})
    : super(AddMoneyProcessingRoute.name, initialChildren: children);

  static const String name = 'AddMoneyProcessingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddMoneyProcessingPage();
    },
  );
}

/// generated route for
/// [BankTransferPage]
class BankTransferRoute extends PageRouteInfo<void> {
  const BankTransferRoute({List<PageRouteInfo>? children})
    : super(BankTransferRoute.name, initialChildren: children);

  static const String name = 'BankTransferRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BankTransferPage();
    },
  );
}

/// generated route for
/// [BuyerCategorySelectionPage]
class BuyerCategorySelectionRoute extends PageRouteInfo<void> {
  const BuyerCategorySelectionRoute({List<PageRouteInfo>? children})
    : super(BuyerCategorySelectionRoute.name, initialChildren: children);

  static const String name = 'BuyerCategorySelectionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const BuyerCategorySelectionPage();
    },
  );
}

/// generated route for
/// [CartPage]
class CartRoute extends PageRouteInfo<void> {
  const CartRoute({List<PageRouteInfo>? children})
    : super(CartRoute.name, initialChildren: children);

  static const String name = 'CartRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CartPage();
    },
  );
}

/// generated route for
/// [ChatDetailsPage]
class ChatDetailsRoute extends PageRouteInfo<ChatDetailsRouteArgs> {
  ChatDetailsRoute({
    required String sessionId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ChatDetailsRoute.name,
         args: ChatDetailsRouteArgs(sessionId: sessionId, key: key),
         rawPathParams: {'sessionId': sessionId},
         initialChildren: children,
       );

  static const String name = 'ChatDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<ChatDetailsRouteArgs>(
        orElse: () =>
            ChatDetailsRouteArgs(sessionId: pathParams.getString('sessionId')),
      );
      return ChatDetailsPage(sessionId: args.sessionId, key: args.key);
    },
  );
}

class ChatDetailsRouteArgs {
  const ChatDetailsRouteArgs({required this.sessionId, this.key});

  final String sessionId;

  final Key? key;

  @override
  String toString() {
    return 'ChatDetailsRouteArgs{sessionId: $sessionId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ChatDetailsRouteArgs) return false;
    return sessionId == other.sessionId && key == other.key;
  }

  @override
  int get hashCode => sessionId.hashCode ^ key.hashCode;
}

/// generated route for
/// [CreateWithdrawalPinPage]
class CreateWithdrawalPinRoute extends PageRouteInfo<void> {
  const CreateWithdrawalPinRoute({List<PageRouteInfo>? children})
    : super(CreateWithdrawalPinRoute.name, initialChildren: children);

  static const String name = 'CreateWithdrawalPinRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CreateWithdrawalPinPage();
    },
  );
}

/// generated route for
/// [DashboardPage]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardPage();
    },
  );
}

/// generated route for
/// [DeliveryConfirmedPage]
class DeliveryConfirmedRoute extends PageRouteInfo<DeliveryConfirmedRouteArgs> {
  DeliveryConfirmedRoute({
    required String orderid,
    required double price,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         DeliveryConfirmedRoute.name,
         args: DeliveryConfirmedRouteArgs(
           orderid: orderid,
           price: price,
           key: key,
         ),
         rawPathParams: {'orderid': orderid, 'price': price},
         initialChildren: children,
       );

  static const String name = 'DeliveryConfirmedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<DeliveryConfirmedRouteArgs>(
        orElse: () => DeliveryConfirmedRouteArgs(
          orderid: pathParams.getString('orderid'),
          price: pathParams.getDouble('price'),
        ),
      );
      return DeliveryConfirmedPage(
        orderid: args.orderid,
        price: args.price,
        key: args.key,
      );
    },
  );
}

class DeliveryConfirmedRouteArgs {
  const DeliveryConfirmedRouteArgs({
    required this.orderid,
    required this.price,
    this.key,
  });

  final String orderid;

  final double price;

  final Key? key;

  @override
  String toString() {
    return 'DeliveryConfirmedRouteArgs{orderid: $orderid, price: $price, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! DeliveryConfirmedRouteArgs) return false;
    return orderid == other.orderid && price == other.price && key == other.key;
  }

  @override
  int get hashCode => orderid.hashCode ^ price.hashCode ^ key.hashCode;
}

/// generated route for
/// [DeliveryDetailsPage]
class DeliveryDetailsRoute extends PageRouteInfo<void> {
  const DeliveryDetailsRoute({List<PageRouteInfo>? children})
    : super(DeliveryDetailsRoute.name, initialChildren: children);

  static const String name = 'DeliveryDetailsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DeliveryDetailsPage();
    },
  );
}

/// generated route for
/// [EditcontactinfoPage]
class EditcontactinfoRoute extends PageRouteInfo<void> {
  const EditcontactinfoRoute({List<PageRouteInfo>? children})
    : super(EditcontactinfoRoute.name, initialChildren: children);

  static const String name = 'EditcontactinfoRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const EditcontactinfoPage();
    },
  );
}

/// generated route for
/// [EmailVerificationPage]
class EmailVerificationRoute extends PageRouteInfo<EmailVerificationRouteArgs> {
  EmailVerificationRoute({
    required String email,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         EmailVerificationRoute.name,
         args: EmailVerificationRouteArgs(email: email, key: key),
         initialChildren: children,
       );

  static const String name = 'EmailVerificationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<EmailVerificationRouteArgs>();
      return EmailVerificationPage(email: args.email, key: args.key);
    },
  );
}

class EmailVerificationRouteArgs {
  const EmailVerificationRouteArgs({required this.email, this.key});

  final String email;

  final Key? key;

  @override
  String toString() {
    return 'EmailVerificationRouteArgs{email: $email, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! EmailVerificationRouteArgs) return false;
    return email == other.email && key == other.key;
  }

  @override
  int get hashCode => email.hashCode ^ key.hashCode;
}

/// generated route for
/// [EnterWithdrawalPinPage]
class EnterWithdrawalPinRoute extends PageRouteInfo<void> {
  const EnterWithdrawalPinRoute({List<PageRouteInfo>? children})
    : super(EnterWithdrawalPinRoute.name, initialChildren: children);

  static const String name = 'EnterWithdrawalPinRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const EnterWithdrawalPinPage();
    },
  );
}

/// generated route for
/// [HomeShellPage]
class HomeShellRoute extends PageRouteInfo<void> {
  const HomeShellRoute({List<PageRouteInfo>? children})
    : super(HomeShellRoute.name, initialChildren: children);

  static const String name = 'HomeShellRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomeShellPage();
    },
  );
}

/// generated route for
/// [MessagesPage]
class MessagesRoute extends PageRouteInfo<void> {
  const MessagesRoute({List<PageRouteInfo>? children})
    : super(MessagesRoute.name, initialChildren: children);

  static const String name = 'MessagesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const MessagesPage();
    },
  );
}

/// generated route for
/// [NotesBoardPage]
class NotesBoardRoute extends PageRouteInfo<void> {
  const NotesBoardRoute({List<PageRouteInfo>? children})
    : super(NotesBoardRoute.name, initialChildren: children);

  static const String name = 'NotesBoardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NotesBoardPage();
    },
  );
}

/// generated route for
/// [OnboardingPage]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingPage();
    },
  );
}

/// generated route for
/// [OrderPage]
class OrderRoute extends PageRouteInfo<void> {
  const OrderRoute({List<PageRouteInfo>? children})
    : super(OrderRoute.name, initialChildren: children);

  static const String name = 'OrderRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OrderPage();
    },
  );
}

/// generated route for
/// [OrderSummaryPage]
class OrderSummaryRoute extends PageRouteInfo<void> {
  const OrderSummaryRoute({List<PageRouteInfo>? children})
    : super(OrderSummaryRoute.name, initialChildren: children);

  static const String name = 'OrderSummaryRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OrderSummaryPage();
    },
  );
}

/// generated route for
/// [OrdersPage]
class OrdersRoute extends PageRouteInfo<OrdersRouteArgs> {
  OrdersRoute({
    required String orderId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         OrdersRoute.name,
         args: OrdersRouteArgs(orderId: orderId, key: key),
         rawPathParams: {'orderid': orderId},
         initialChildren: children,
       );

  static const String name = 'OrdersRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<OrdersRouteArgs>(
        orElse: () => OrdersRouteArgs(orderId: pathParams.getString('orderid')),
      );
      return OrdersPage(orderId: args.orderId, key: args.key);
    },
  );
}

class OrdersRouteArgs {
  const OrdersRouteArgs({required this.orderId, this.key});

  final String orderId;

  final Key? key;

  @override
  String toString() {
    return 'OrdersRouteArgs{orderId: $orderId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! OrdersRouteArgs) return false;
    return orderId == other.orderId && key == other.key;
  }

  @override
  int get hashCode => orderId.hashCode ^ key.hashCode;
}

/// generated route for
/// [PaymentMethodPage]
class PaymentMethodRoute extends PageRouteInfo<void> {
  const PaymentMethodRoute({List<PageRouteInfo>? children})
    : super(PaymentMethodRoute.name, initialChildren: children);

  static const String name = 'PaymentMethodRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentMethodPage();
    },
  );
}

/// generated route for
/// [PaymentProcessingPage]
class PaymentProcessingRoute extends PageRouteInfo<void> {
  const PaymentProcessingRoute({List<PageRouteInfo>? children})
    : super(PaymentProcessingRoute.name, initialChildren: children);

  static const String name = 'PaymentProcessingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentProcessingPage();
    },
  );
}

/// generated route for
/// [PaymentSuccessPage]
class PaymentSuccessRoute extends PageRouteInfo<void> {
  const PaymentSuccessRoute({List<PageRouteInfo>? children})
    : super(PaymentSuccessRoute.name, initialChildren: children);

  static const String name = 'PaymentSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PaymentSuccessPage();
    },
  );
}

/// generated route for
/// [PersonalRequestDetailPage]
class PersonalRequestDetailRoute
    extends PageRouteInfo<PersonalRequestDetailRouteArgs> {
  PersonalRequestDetailRoute({
    required String requestId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         PersonalRequestDetailRoute.name,
         args: PersonalRequestDetailRouteArgs(requestId: requestId, key: key),
         initialChildren: children,
       );

  static const String name = 'PersonalRequestDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PersonalRequestDetailRouteArgs>();
      return PersonalRequestDetailPage(
        requestId: args.requestId,
        key: args.key,
      );
    },
  );
}

class PersonalRequestDetailRouteArgs {
  const PersonalRequestDetailRouteArgs({required this.requestId, this.key});

  final String requestId;

  final Key? key;

  @override
  String toString() {
    return 'PersonalRequestDetailRouteArgs{requestId: $requestId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PersonalRequestDetailRouteArgs) return false;
    return requestId == other.requestId && key == other.key;
  }

  @override
  int get hashCode => requestId.hashCode ^ key.hashCode;
}

/// generated route for
/// [PersonalRequestsPage]
class PersonalRequestsRoute extends PageRouteInfo<void> {
  const PersonalRequestsRoute({List<PageRouteInfo>? children})
    : super(PersonalRequestsRoute.name, initialChildren: children);

  static const String name = 'PersonalRequestsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const PersonalRequestsPage();
    },
  );
}

/// generated route for
/// [PhoneVerificationPage]
class PhoneVerificationRoute extends PageRouteInfo<PhoneVerificationRouteArgs> {
  PhoneVerificationRoute({
    required String phoneNumber,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         PhoneVerificationRoute.name,
         args: PhoneVerificationRouteArgs(phoneNumber: phoneNumber, key: key),
         initialChildren: children,
       );

  static const String name = 'PhoneVerificationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<PhoneVerificationRouteArgs>();
      return PhoneVerificationPage(
        phoneNumber: args.phoneNumber,
        key: args.key,
      );
    },
  );
}

class PhoneVerificationRouteArgs {
  const PhoneVerificationRouteArgs({required this.phoneNumber, this.key});

  final String phoneNumber;

  final Key? key;

  @override
  String toString() {
    return 'PhoneVerificationRouteArgs{phoneNumber: $phoneNumber, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! PhoneVerificationRouteArgs) return false;
    return phoneNumber == other.phoneNumber && key == other.key;
  }

  @override
  int get hashCode => phoneNumber.hashCode ^ key.hashCode;
}

/// generated route for
/// [ProductDetailPage]
class ProductDetailRoute extends PageRouteInfo<ProductDetailRouteArgs> {
  ProductDetailRoute({
    required String productId,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         ProductDetailRoute.name,
         args: ProductDetailRouteArgs(productId: productId, key: key),
         initialChildren: children,
       );

  static const String name = 'ProductDetailRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<ProductDetailRouteArgs>();
      return ProductDetailPage(productId: args.productId, key: args.key);
    },
  );
}

class ProductDetailRouteArgs {
  const ProductDetailRouteArgs({required this.productId, this.key});

  final String productId;

  final Key? key;

  @override
  String toString() {
    return 'ProductDetailRouteArgs{productId: $productId, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! ProductDetailRouteArgs) return false;
    return productId == other.productId && key == other.key;
  }

  @override
  int get hashCode => productId.hashCode ^ key.hashCode;
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePage();
    },
  );
}

/// generated route for
/// [RequestSubmittedPage]
class RequestSubmittedRoute extends PageRouteInfo<void> {
  const RequestSubmittedRoute({List<PageRouteInfo>? children})
    : super(RequestSubmittedRoute.name, initialChildren: children);

  static const String name = 'RequestSubmittedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RequestSubmittedPage();
    },
  );
}

/// generated route for
/// [RestaurantsPage]
class RestaurantsRoute extends PageRouteInfo<RestaurantsRouteArgs> {
  RestaurantsRoute({
    required String restaurantid,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         RestaurantsRoute.name,
         args: RestaurantsRouteArgs(restaurantid: restaurantid, key: key),
         rawPathParams: {'restaurantid': restaurantid},
         initialChildren: children,
       );

  static const String name = 'RestaurantsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<RestaurantsRouteArgs>(
        orElse: () => RestaurantsRouteArgs(
          restaurantid: pathParams.getString('restaurantid'),
        ),
      );
      return RestaurantsPage(restaurantid: args.restaurantid, key: args.key);
    },
  );
}

class RestaurantsRouteArgs {
  const RestaurantsRouteArgs({required this.restaurantid, this.key});

  final String restaurantid;

  final Key? key;

  @override
  String toString() {
    return 'RestaurantsRouteArgs{restaurantid: $restaurantid, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! RestaurantsRouteArgs) return false;
    return restaurantid == other.restaurantid && key == other.key;
  }

  @override
  int get hashCode => restaurantid.hashCode ^ key.hashCode;
}

/// generated route for
/// [RiderRegistrationPage]
class RiderRegistrationRoute extends PageRouteInfo<void> {
  const RiderRegistrationRoute({List<PageRouteInfo>? children})
    : super(RiderRegistrationRoute.name, initialChildren: children);

  static const String name = 'RiderRegistrationRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RiderRegistrationPage();
    },
  );
}

/// generated route for
/// [RoleSelectionPage]
class RoleSelectionRoute extends PageRouteInfo<void> {
  const RoleSelectionRoute({List<PageRouteInfo>? children})
    : super(RoleSelectionRoute.name, initialChildren: children);

  static const String name = 'RoleSelectionRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const RoleSelectionPage();
    },
  );
}

/// generated route for
/// [SavedAddressesPage]
class SavedAddressesRoute extends PageRouteInfo<void> {
  const SavedAddressesRoute({List<PageRouteInfo>? children})
    : super(SavedAddressesRoute.name, initialChildren: children);

  static const String name = 'SavedAddressesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SavedAddressesPage();
    },
  );
}

/// generated route for
/// [SavedPaymentMethodsPage]
class SavedPaymentMethodsRoute extends PageRouteInfo<void> {
  const SavedPaymentMethodsRoute({List<PageRouteInfo>? children})
    : super(SavedPaymentMethodsRoute.name, initialChildren: children);

  static const String name = 'SavedPaymentMethodsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SavedPaymentMethodsPage();
    },
  );
}

/// generated route for
/// [SearchPage]
class SearchRoute extends PageRouteInfo<void> {
  const SearchRoute({List<PageRouteInfo>? children})
    : super(SearchRoute.name, initialChildren: children);

  static const String name = 'SearchRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SearchPage();
    },
  );
}

/// generated route for
/// [SecurityPinPage]
class SecurityPinRoute extends PageRouteInfo<void> {
  const SecurityPinRoute({List<PageRouteInfo>? children})
    : super(SecurityPinRoute.name, initialChildren: children);

  static const String name = 'SecurityPinRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SecurityPinPage();
    },
  );
}

/// generated route for
/// [SellerMerchantTypePage]
class SellerMerchantTypeRoute extends PageRouteInfo<void> {
  const SellerMerchantTypeRoute({List<PageRouteInfo>? children})
    : super(SellerMerchantTypeRoute.name, initialChildren: children);

  static const String name = 'SellerMerchantTypeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SellerMerchantTypePage();
    },
  );
}

/// generated route for
/// [SellerProductsPage]
class SellerProductsRoute extends PageRouteInfo<void> {
  const SellerProductsRoute({List<PageRouteInfo>? children})
    : super(SellerProductsRoute.name, initialChildren: children);

  static const String name = 'SellerProductsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SellerProductsPage();
    },
  );
}

/// generated route for
/// [SettingsPage]
class SettingsRoute extends PageRouteInfo<void> {
  const SettingsRoute({List<PageRouteInfo>? children})
    : super(SettingsRoute.name, initialChildren: children);

  static const String name = 'SettingsRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsPage();
    },
  );
}

/// generated route for
/// [SignInPage]
class SignInRoute extends PageRouteInfo<void> {
  const SignInRoute({List<PageRouteInfo>? children})
    : super(SignInRoute.name, initialChildren: children);

  static const String name = 'SignInRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignInPage();
    },
  );
}

/// generated route for
/// [SplashPage]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashPage();
    },
  );
}

/// generated route for
/// [TrackOrderPage]
class TrackOrderRoute extends PageRouteInfo<TrackOrderRouteArgs> {
  TrackOrderRoute({
    required String orderid,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         TrackOrderRoute.name,
         args: TrackOrderRouteArgs(orderid: orderid, key: key),
         rawPathParams: {'orderid': orderid},
         initialChildren: children,
       );

  static const String name = 'TrackOrderRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final pathParams = data.inheritedPathParams;
      final args = data.argsAs<TrackOrderRouteArgs>(
        orElse: () =>
            TrackOrderRouteArgs(orderid: pathParams.getString('orderid')),
      );
      return TrackOrderPage(orderid: args.orderid, key: args.key);
    },
  );
}

class TrackOrderRouteArgs {
  const TrackOrderRouteArgs({required this.orderid, this.key});

  final String orderid;

  final Key? key;

  @override
  String toString() {
    return 'TrackOrderRouteArgs{orderid: $orderid, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! TrackOrderRouteArgs) return false;
    return orderid == other.orderid && key == other.key;
  }

  @override
  int get hashCode => orderid.hashCode ^ key.hashCode;
}

/// generated route for
/// [WalletPage]
class WalletRoute extends PageRouteInfo<void> {
  const WalletRoute({List<PageRouteInfo>? children})
    : super(WalletRoute.name, initialChildren: children);

  static const String name = 'WalletRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WalletPage();
    },
  );
}

/// generated route for
/// [WishlistPage]
class WishlistRoute extends PageRouteInfo<void> {
  const WishlistRoute({List<PageRouteInfo>? children})
    : super(WishlistRoute.name, initialChildren: children);

  static const String name = 'WishlistRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WishlistPage();
    },
  );
}

/// generated route for
/// [WithdrawalInitiatedPage]
class WithdrawalInitiatedRoute
    extends PageRouteInfo<WithdrawalInitiatedRouteArgs> {
  WithdrawalInitiatedRoute({
    required double amount,
    Key? key,
    List<PageRouteInfo>? children,
  }) : super(
         WithdrawalInitiatedRoute.name,
         args: WithdrawalInitiatedRouteArgs(amount: amount, key: key),
         initialChildren: children,
       );

  static const String name = 'WithdrawalInitiatedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<WithdrawalInitiatedRouteArgs>();
      return WithdrawalInitiatedPage(amount: args.amount, key: args.key);
    },
  );
}

class WithdrawalInitiatedRouteArgs {
  const WithdrawalInitiatedRouteArgs({required this.amount, this.key});

  final double amount;

  final Key? key;

  @override
  String toString() {
    return 'WithdrawalInitiatedRouteArgs{amount: $amount, key: $key}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WithdrawalInitiatedRouteArgs) return false;
    return amount == other.amount && key == other.key;
  }

  @override
  int get hashCode => amount.hashCode ^ key.hashCode;
}

/// generated route for
/// [WithdrawalPage]
class WithdrawalRoute extends PageRouteInfo<void> {
  const WithdrawalRoute({List<PageRouteInfo>? children})
    : super(WithdrawalRoute.name, initialChildren: children);

  static const String name = 'WithdrawalRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const WithdrawalPage();
    },
  );
}
