import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';
import 'package:vorapicks/features/wishlist/presentation/providers/wishlist_notifier.dart';

@RoutePage()
class HomeShellPage extends ConsumerStatefulWidget {
  const HomeShellPage({super.key});

  @override
  ConsumerState<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends ConsumerState<HomeShellPage> {
  @override
  Widget build(BuildContext context) {
    final role = ref.watch(currentRoleProvider);

    final List<PageRouteInfo<dynamic>> routes;
    final List<BottomNavigationBarItem> items;

    if (role == UserRole.buyer) {
      routes = const [
        DashboardRoute(),
        WishlistRoute(),
        OrderRoute(),
        MessagesRoute(),
        ProfileRoute(),
      ];
      items = [
        BottomNavigationBarItem(
          label: 'Home',
          icon: Icon(PhosphorIcons.house()),
          activeIcon: Icon(PhosphorIcons.house()),
        ),
        BottomNavigationBarItem(
          label: 'Saved',
          icon: Icon(PhosphorIcons.heart()),
          activeIcon: Icon(PhosphorIcons.heart()),
        ),
        BottomNavigationBarItem(
          label: 'Order',
          icon: Icon(PhosphorIcons.shoppingBag()),
          activeIcon: Icon(PhosphorIcons.shoppingBag()),
        ),
        BottomNavigationBarItem(
          label: 'Messages',
          icon: Icon(PhosphorIcons.chat()),
          activeIcon: Icon(PhosphorIcons.chat()),
        ),
        BottomNavigationBarItem(
          label: 'Profile',
          icon: Icon(PhosphorIcons.user()),
          activeIcon: Icon(PhosphorIcons.user()),
        ),
      ];
    } else if (role == UserRole.rider) {
      routes = const [
        DashboardRoute(),
        WalletRoute(),
        MessagesRoute(),
        ProfileRoute(),
      ];
      items = [
        BottomNavigationBarItem(
          label: 'Home',
          icon: Icon(PhosphorIcons.house()),
          activeIcon: Icon(PhosphorIcons.house()),
        ),
        BottomNavigationBarItem(
          label: 'Earnings',
          icon: Icon(PhosphorIcons.wallet()),
          activeIcon: Icon(PhosphorIcons.wallet()),
        ),
        BottomNavigationBarItem(
          label: 'Messages',
          icon: Icon(PhosphorIcons.chatTeardropDots()),
          activeIcon: Icon(PhosphorIcons.chatTeardropDots()),
        ),
        BottomNavigationBarItem(
          label: 'Profile',
          icon: Icon(PhosphorIcons.userCircle()),
          activeIcon: Icon(PhosphorIcons.userCircle()),
        ),
      ];
    } else {
      routes = const [
        DashboardRoute(),
        SellerProductsRoute(),
        OrderRoute(),
        MessagesRoute(),
        ProfileRoute(),
      ];
      items = [
        BottomNavigationBarItem(
          label: 'Home',
          icon: Icon(PhosphorIcons.house()),
          activeIcon: Icon(PhosphorIcons.house()),
        ),
        BottomNavigationBarItem(
          label: 'Product',
          icon: Icon(PhosphorIcons.storefront()),
          activeIcon: Icon(PhosphorIcons.storefront()),
        ),
        BottomNavigationBarItem(
          label: 'Order',
          icon: Icon(PhosphorIcons.shoppingCart()),
          activeIcon: Icon(PhosphorIcons.shoppingCart()),
        ),
        BottomNavigationBarItem(
          label: 'Messages',
          icon: Icon(PhosphorIcons.chatTeardropDots()),
          activeIcon: Icon(PhosphorIcons.chatTeardropDots()),
        ),
        BottomNavigationBarItem(
          label: 'Profile',
          icon: Icon(PhosphorIcons.userCircle()),
          activeIcon: Icon(PhosphorIcons.userCircle()),
        ),
      ];
    }

    return AutoTabsScaffold(
      routes: routes,
      bottomNavigationBuilder: (_, tabsRouter) {
        final hideNav = !routes.any(
          (route) => route.routeName == context.topRoute.name,
        );

        return TweenAnimationBuilder<double>(
          tween: Tween<double>(begin: hideNav ? 0 : 1, end: hideNav ? 1 : 0),
          duration: const Duration(milliseconds: 200),
          child: Container(
            height: Platform.isAndroid ? 85 : 90,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: context.colors.vpWhite,
              border: Border(
                top: BorderSide(
                  color: context.colors.vpStroke,
                  width: 1.5,
                ),
              ),
            ),
            child: BottomNavigationBar(
              currentIndex: tabsRouter.activeIndex,
              type: BottomNavigationBarType.fixed,
              selectedItemColor: context.colors.vpSecondary,
              unselectedItemColor: context.colors.vpMuteText,
              selectedLabelStyle: context.semiBold16.copyWith(fontSize: 12),
              unselectedLabelStyle: context.regular12.copyWith(fontSize: 12),
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconSize: 22,
              enableFeedback: true,
              onTap: (index) {
                tabsRouter.setActiveIndex(index);
                if (role == UserRole.buyer && index == 1) {
                  ref.read(wishlistProvider.notifier).refresh();
                }
              },
              items: items,
            ),
          ),
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, value * 100),
              child: Opacity(
                opacity: (1 - value).clamp(0.0, 1.0),
                child: child,
              ),
            );
          },
        );
      },
    );
  }
}
