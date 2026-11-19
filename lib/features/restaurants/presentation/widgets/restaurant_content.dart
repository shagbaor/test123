import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/restaurants/presentation/providers/restaurants_notifier.dart';
import 'package:vorapicks/features/restaurants/presentation/widgets/category_tabs.dart';
import 'package:vorapicks/features/restaurants/presentation/widgets/menu_item_card.dart';
import 'package:vorapicks/features/restaurants/presentation/widgets/restaurant_info.dart';
import 'package:vorapicks/features/restaurants/presentation/widgets/view_order_bar.dart';

class RestaurantContent extends ConsumerStatefulWidget {
  const RestaurantContent({
    required this.restaurantId,
    super.key,
  });

  final String restaurantId;

  @override
  ConsumerState<RestaurantContent> createState() => _RestaurantContentState();
}

class _RestaurantContentState extends ConsumerState<RestaurantContent> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(restaurantsProvider(widget.restaurantId));
    final notifier = ref.read(
      restaurantsProvider(widget.restaurantId).notifier,
    );
    final restaurant = state.restaurant!;

    final topPadding = MediaQuery.viewPaddingOf(context).top;

    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              // Scrollable Body
              SingleChildScrollView(
                child: Column(
                  children: [
                    // Hero Image Banner Stack with Floating Logo
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Hero Image
                        SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: Image.asset(
                            restaurant.heroImageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => ColoredBox(
                              color: context.colors.vpLightGrey,
                              child: Center(
                                child: Icon(
                                  PhosphorIcons.forkKnife(),
                                  size: 48,
                                  color: context.colors.vpMuteText,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Floating Circular Logo Avatar at bottom center of banner
                        Positioned(
                          bottom: -40,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: context.colors.vpWhite,
                                border: Border.all(
                                  color: context.colors.vpWhite,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.08),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  restaurant.logoImageUrl ??
                                      restaurant.heroImageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => Icon(
                                    PhosphorIcons.storefront(),
                                    color: context.colors.vpPrimary,
                                    size: 28,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(32), // Space for floating logo avatar
                    // Restaurant Main Content Info
                    RestaurantInfo(restaurant: restaurant),
                    const Gap(12),
                    // Category Tabs Bar
                    CategoryTabs(
                      categories: restaurant.categories,
                      selectedId: state.selectedCategoryId,
                      onTap: notifier.selectCategory,
                    ),
                    const Gap(16),
                    // Filtered Menu Items
                    ...state.filteredMenuItems.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(
                          left: 16,
                          right: 16,
                          bottom: 12,
                        ),
                        child: MenuItemCard(
                          item: item,
                          onTap: () => context.router.push(
                            ProductDetailRoute(productId: item.id),
                          ),
                          onAdd: () {
                            notifier.addToCart(item);
                            AppNotification.success(
                              '${item.name} added to cart',
                            );
                          },
                        ),
                      ),
                    ),
                    const Gap(100),
                  ],
                ),
              ),
              // Floating Header Action Buttons Row over Hero Banner
              Positioned(
                top: topPadding + 8,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Back Arrow Button
                    GestureDetector(
                      onTap: () => context.router.maybePop(),
                      child: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: context.colors.vpWhite,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          PhosphorIcons.arrowLeft(),
                          color: context.colors.vpTextColor,
                          size: 20,
                        ),
                      ),
                    ),
                    // Right Action Buttons (Favorite, Search, Group Checkout)
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              _isFavorite = !_isFavorite;
                            });
                            AppNotification.info(
                              _isFavorite
                                  ? 'Added to favorites'
                                  : 'Removed from favorites',
                            );
                          },
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: context.colors.vpWhite,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              _isFavorite
                                  ? PhosphorIcons.heart(PhosphorIconsStyle.fill)
                                  : PhosphorIcons.heart(),
                              color: _isFavorite
                                  ? context.colors.vpRed
                                  : context.colors.vpTextColor,
                              size: 20,
                            ),
                          ),
                        ),
                        const Gap(8),
                        GestureDetector(
                          onTap: () => context.router.push(const SearchRoute()),
                          child: Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: context.colors.vpWhite,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              PhosphorIcons.magnifyingGlass(),
                              color: context.colors.vpTextColor,
                              size: 20,
                            ),
                          ),
                        ),
                        const Gap(8),
                        GestureDetector(
                          onTap: () {
                            AppNotification.info(
                              'Group checkout feature coming soon',
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: context.colors.vpWhite,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.1),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Text(
                              'Group checkout',
                              style: context.semiBold14.copyWith(
                                fontSize: 13,
                                color: context.colors.vpTextColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (state.cartItemCount > 0)
          ViewOrderBar(restaurantId: widget.restaurantId),
      ],
    );
  }
}
