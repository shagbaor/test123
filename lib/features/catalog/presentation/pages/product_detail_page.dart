import 'package:auto_route/auto_route.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_icon_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/core/widget/app_responsive_scroller.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';
import 'package:vorapicks/features/catalog/presentation/providers/catalog_notifier.dart';
import 'package:vorapicks/features/catalog/presentation/widgets/metric_card.dart';
import 'package:vorapicks/features/catalog/presentation/widgets/product_detail_header.dart';
import 'package:vorapicks/features/catalog/presentation/widgets/product_detail_tab.dart';
import 'package:vorapicks/features/catalog/presentation/widgets/product_quantity_selector.dart';

@RoutePage()
class ProductDetailPage extends ConsumerStatefulWidget {
  const ProductDetailPage({required this.productId, super.key});

  final String productId;

  @override
  ConsumerState<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends ConsumerState<ProductDetailPage> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(catalogProvider(widget.productId));
    final notifier = ref.read(catalogProvider(widget.productId).notifier);
    final isLoading = state.isLoading;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: AppResponsiveScroller(
                child: Column(
                  children: [
                    ProductDetailHeader(productId: widget.productId),
                    if (isLoading)
                      Expanded(
                        child: Center(
                          child: CircularProgressIndicator(
                            color: context.colors.vpGreen,
                          ),
                        ),
                      )
                    else ...[
                      const Gap(15),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.vpGreenLight,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                state.product!.category,
                                style: context.regular12.copyWith(
                                  color: context.colors.vpGreen,
                                  fontWeight: .w600,
                                ),
                              ),
                            ),
                            const Gap(10),
                            Row(
                              children: [
                                Flexible(
                                  fit: FlexFit.tight,
                                  child: Text(
                                    state.product!.name,
                                    style: context.semiBold20,
                                  ),
                                ),
                                const Gap(10),
                                Text(
                                  state.product!.price.formatted,
                                  style: context.semiBold20.copyWith(
                                    color: context.colors.vpGreen,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Flexible(
                                  fit: FlexFit.tight,
                                  child: Row(
                                    children: [
                                      RatingBar.readOnly(
                                        filledIcon: PhosphorIcons.star(
                                          PhosphorIconsStyle.fill,
                                        ),
                                        emptyIcon: PhosphorIcons.star(
                                          PhosphorIconsStyle.duotone,
                                        ),
                                        emptyColor: context.colors.walletOrange,
                                        filledColor:
                                            context.colors.walletOrange,
                                        initialRating: 4,
                                        size: 14,
                                      ),
                                      const Gap(5),
                                      Text(
                                        '4.6',
                                        style: context.semiBold16.copyWith(
                                          color: context.colors.vpMuteText,
                                          fontSize: 14,
                                          fontWeight: .w700,
                                        ),
                                      ),
                                      const Gap(5),
                                      Text(
                                        '(${state.product!.soldCount} reviews)',
                                        style: context.regular12.copyWith(
                                          color: context.colors.vpMuteText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Gap(10),
                                Text(
                                  'per kg',
                                  style: context.regular12.copyWith(
                                    color: context.colors.vpMuteText,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(16),
                            Row(
                              spacing: 14,
                              children: [
                                MetricCard(
                                  title: 'In Stock',
                                  value: '${state.product!.stockCount}',
                                  titleColor: context.colors.vpGreen,
                                ),
                                MetricCard(
                                  title: 'Sold',
                                  value: '${state.product!.soldCount}+',
                                  titleColor: context.colors.walletOrange,
                                ),
                                MetricCard(
                                  title: 'Delivery',
                                  value: state.product!.deliveryEstimate,
                                ),
                              ],
                            ),
                            const Gap(16),
                            ProductDetailTabBar(
                              productId: widget.productId,
                            ),
                            const Gap(16),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      AppIconButton(
                        icon: PhosphorIcons.arrowLeft(),
                        isCircle: true,
                        onTap: () => context.router.maybePop(),
                        backgroundColor: context.colors.vpWhite,
                      ),
                      if (!isLoading) ...[
                        const Spacer(),
                        AppIconButton(
                          icon: PhosphorIcons.heart(),
                          isCircle: true,
                          backgroundColor: context.colors.vpWhite,
                        ),
                        const Gap(10),
                        AppIconButton(
                          icon: PhosphorIcons.shareNetwork(),
                          isCircle: true,
                          backgroundColor: context.colors.vpWhite,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: .min,
            children: [
              const Gap(10),
              ProductQuantitySelector(
                productId: widget.productId,
              ),
              const Gap(10),
              AppButton(
                text: 'Add to Cart (${state.product?.price.formatted})',
                onPressed: () async {
                  final success = await notifier.addToCart();
                  if (success && context.mounted) {
                    ref.read(cartProvider.notifier).refresh();
                    AppNotification.success('Item added to cart');
                    context.router.maybePop();
                  }
                },
                disabled: isLoading || state.product == null,
                isLoading: state.isAddingToCart,
              ),
              const Gap(32),
            ],
          ),
        ),
      ),
    );
  }
}
