// ignore_for_file: directives_ordering

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/app/app.dart';
import 'package:vorapicks/app/app_flow.dart';
import 'package:vorapicks/features/activity_feed/presentation/pages/activity_feed_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/account_setup_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/email_verification_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/onboarding_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/role_selection_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/sign_in_page.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:vorapicks/features/dashboard/presentation/pages/search_page.dart';
import 'package:vorapicks/app/home_shell_page.dart';
import 'package:vorapicks/features/settings/presentation/pages/settings_page.dart';
import 'package:vorapicks/features/notes_board/presentation/pages/notes_board_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/phone_verification_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/buyer_category_selection_page.dart';
import 'package:vorapicks/features/orders/presentation/pages/order_page.dart';
import 'package:vorapicks/features/messages/presentation/pages/messages_page.dart';
import 'package:vorapicks/features/messages/presentation/pages/chat_details_page.dart';
import 'package:vorapicks/features/cart/presentation/pages/cart_page.dart';
import 'package:vorapicks/features/orders/presentation/pages/orders_page.dart';
import 'package:vorapicks/features/checkout/presentation/pages/delivery_details_page.dart';
import 'package:vorapicks/features/checkout/presentation/pages/payment_method_page.dart';
import 'package:vorapicks/features/checkout/presentation/pages/order_summary_page.dart';
import 'package:vorapicks/features/checkout/presentation/pages/bank_transfer_page.dart';
import 'package:vorapicks/features/checkout/presentation/pages/payment_processing_page.dart';
import 'package:vorapicks/features/checkout/presentation/pages/payment_success_page.dart';
import 'package:vorapicks/app/role_guard.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/restaurants/presentation/pages/restaurants_page.dart';
import 'package:vorapicks/features/profile/presentation/pages/profile_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/wallet_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/add_money_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/add_money_amount_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/add_money_bank_transfer_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/add_money_processing_page.dart';
import 'package:vorapicks/features/catalog/presentation/pages/product_detail_page.dart';
import 'package:vorapicks/features/wishlist/presentation/pages/wishlist_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/saved_payment_methods_page.dart';
import 'package:vorapicks/features/profile/presentation/pages/saved_addresses_page.dart';
import 'package:vorapicks/features/orders/presentation/pages/request_submitted_page.dart';
import 'package:vorapicks/features/orders/presentation/pages/track_order_page.dart';
import 'package:vorapicks/features/orders/presentation/pages/delivery_confirmed_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/rider_registration_page.dart';
import 'package:vorapicks/features/catalog/presentation/pages/seller_products_page.dart';
import 'package:vorapicks/features/orders/presentation/pages/personal_requests_page.dart';
import 'package:vorapicks/features/orders/presentation/pages/personal_request_detail_page.dart';
import 'package:vorapicks/features/profile/presentation/pages/editcontactinfo_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/withdrawal_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/withdrawal_initiated_page.dart';
import 'package:vorapicks/features/auth/presentation/pages/seller_merchant_type_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/create_withdrawal_pin_page.dart';
import 'package:vorapicks/features/wallet/presentation/pages/enter_withdrawal_pin_page.dart';
import 'package:vorapicks/features/settings/presentation/pages/security_pin_page.dart';
// scaffold-route-imports

part 'router.gr.dart';

final appRouterProvider = Provider<AppRouterConfig>(AppRouterConfig.new);

List<PageRouteInfo<dynamic>> buildStackForFlow(ResolvedAppFlow flow) {
  switch (flow.destination) {
    case AppFlowDestination.splash:
      return [const SplashRoute()];
    case AppFlowDestination.onboarding:
      return [const OnboardingRoute()];
    case AppFlowDestination.roleSelection:
      return [const RoleSelectionRoute()];
    case AppFlowDestination.buyerCategorySelection:
      return [const BuyerCategorySelectionRoute()];
    case AppFlowDestination.riderRegistration:
      return [const RiderRegistrationRoute()];
    case AppFlowDestination.sellerMerchantType:
      return [const SellerMerchantTypeRoute()];
    case AppFlowDestination.dashboard:
      return [const HomeShellRoute()];
    case AppFlowDestination.accountSetup:
      return [const AccountSetupRoute()];
    case AppFlowDestination.emailVerification:
      return [EmailVerificationRoute(email: flow.pendingEmail ?? '')];
  }
}

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouterConfig extends RootStackRouter {
  AppRouterConfig(this.ref);

  final Ref ref;

  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: SignInRoute.page),
    AutoRoute(page: RoleSelectionRoute.page),
    AutoRoute(page: EmailVerificationRoute.page),
    AutoRoute(page: AccountSetupRoute.page),
    AutoRoute(page: ActivityFeedRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: SettingsRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: NotesBoardRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(
      page: HomeShellRoute.page,
      guards: [AuthGuard(ref)],
      children: [
        AutoRoute(page: DashboardRoute.page, initial: true),
        AutoRoute(page: WishlistRoute.page),
        AutoRoute(page: OrderRoute.page),
        AutoRoute(page: MessagesRoute.page),
        AutoRoute(page: ProfileRoute.page),
        AutoRoute(page: WalletRoute.page),
        AutoRoute(page: SellerProductsRoute.page),
        // scaffold-child-routes:HomeShellRoute
      ],
    ),
    AutoRoute(page: PhoneVerificationRoute.page),
    AutoRoute(page: BuyerCategorySelectionRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: RiderRegistrationRoute.page, guards: [AuthGuard(ref)]),

    AutoRoute(
      page: CartRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(
      page: OrdersRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(
      page: DeliveryDetailsRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(
      page: PaymentMethodRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(
      page: OrderSummaryRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(
      page: BankTransferRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(
      page: PaymentProcessingRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(
      page: PaymentSuccessRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(page: ChatDetailsRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(
      page: RestaurantsRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
    AutoRoute(page: WalletRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: AddMoneyRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: AddMoneyAmountRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: AddMoneyBankTransferRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: AddMoneyProcessingRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: ProductDetailRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: SavedPaymentMethodsRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: SavedAddressesRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(page: RequestSubmittedRoute.page, guards: [AuthGuard(ref)]),
    AutoRoute(
      page: SearchRoute.page,
      guards: [
        AuthGuard(ref),
        RoleGuard(ref, {UserRole.buyer}),
      ],
    ),
        AutoRoute(page: TrackOrderRoute.page, guards: [AuthGuard(ref)]),
        AutoRoute(page: DeliveryConfirmedRoute.page, guards: [AuthGuard(ref)]),
        AutoRoute(page: SellerProductsRoute.page),
        AutoRoute(page: PersonalRequestsRoute.page),
        AutoRoute(page: PersonalRequestDetailRoute.page),
        AutoRoute(
          page: EditcontactinfoRoute.page,
          guards: [
            AuthGuard(ref),
            RoleGuard(ref, {UserRole.seller}),
          ],
        ),
        AutoRoute(
          page: WithdrawalRoute.page,
          guards: [
            AuthGuard(ref),
            RoleGuard(ref, {UserRole.seller, UserRole.rider}),
          ],
        ),
        AutoRoute(
          page: WithdrawalInitiatedRoute.page,
          guards: [
            AuthGuard(ref),
            RoleGuard(ref, {UserRole.seller, UserRole.rider}),
          ],
        ),
        AutoRoute(
          page: SellerMerchantTypeRoute.page,
          guards: [
            AuthGuard(ref),
            RoleGuard(ref, {UserRole.seller}),
          ],
        ),
        AutoRoute(page: CreateWithdrawalPinRoute.page, guards: [AuthGuard(ref)]),
        AutoRoute(page: EnterWithdrawalPinRoute.page, guards: [AuthGuard(ref)]),
        AutoRoute(page: SecurityPinRoute.page, guards: [AuthGuard(ref)]),
    // scaffold-routes
  ];
}

class AuthGuard extends AutoRouteGuard {
  AuthGuard(this.ref);

  final Ref ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(appAuthStateProvider);
    final flow = ref.read(appFlowResolverProvider).resolve(authState);

    if (flow.canAccessProtectedRoutes) {
      if (flow.destination == AppFlowDestination.accountSetup &&
          resolver.route.name != AccountSetupRoute.name) {
        router.replaceAll(buildStackForFlow(flow));
        resolver.next(false);
        return;
      }

      resolver.next();
      return;
    }

    router.replaceAll(buildStackForFlow(flow));
    resolver.next(false);
  }
}
