import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/home_notifier.dart';

class BuyerDashboardProductsSection extends ConsumerWidget {
  const BuyerDashboardProductsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);
    final products = state.products;
    final isLoading = state.isLoading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'All Products',
              style: context.semiBold20.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: context.colors.vpTextColor,
              ),
            ),
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: context.colors.vpLightGrey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    PhosphorIcons.squaresFour(),
                    size: 18,
                    color: context.colors.vpTextColor,
                  ),
                ),
                const Gap(8),
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: context.colors.vpLightGrey,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    PhosphorIcons.list(),
                    size: 18,
                    color: context.colors.vpIconColor,
                  ),
                ),
              ],
            ),
          ],
        ),
        const Gap(16),
        if (isLoading && products.isEmpty)
          AppShimmer(
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: 4,
              itemBuilder: (context, index) => const ShimmerBox(
                width: double.infinity,
                height: 220,
                borderRadius: 12,
              ),
            ),
          )
        else if (products.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'No products found',
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
            ),
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              return GestureDetector(
                onTap: () => context.router.push(
                  ProductDetailRoute(productId: product.id),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: context.colors.vpWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: context.colors.vpStroke),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 3,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: Image.asset(
                                product.images.first,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => ColoredBox(
                                  color: context.colors.vpLightGrey,
                                  child: Center(
                                    child: Icon(
                                      PhosphorIcons.image(),
                                      color: context.colors.vpMuteText,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () => ref
                                    .read(homeProvider.notifier)
                                    .toggleFavorite(product.id),
                                child: Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: context.colors.vpWhite.withValues(
                                      alpha: 0.9,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    product.isFavorite
                                        ? PhosphorIcons.heart(
                                            PhosphorIconsStyle.fill,
                                          )
                                        : PhosphorIcons.heart(),
                                    size: 16,
                                    color: product.isFavorite
                                        ? context.colors.vpRed
                                        : context.colors.vpMuteText,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (product.vendorName.isNotEmpty) ...[
                                Text(
                                  product.vendorName,
                                  style: context.regular12.copyWith(
                                    fontSize: 11,
                                    color: context.colors.vpMuteText,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const Gap(2),
                              ],
                              Text(
                                product.name,
                                style: context.semiBold16.copyWith(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: context.colors.vpTextColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const Gap(4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        product.price.formatted,
                                        style: context.semiBold16.copyWith(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: context.colors.vpGreen,
                                        ),
                                      ),
                                      Text(
                                        product.unitLabel,
                                        style: context.regular12.copyWith(
                                          fontSize: 11,
                                          color: context.colors.vpMuteText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  GestureDetector(
                                    onTap: () => AppNotification.success(
                                      '${product.name} added to cart',
                                    ),
                                    child: Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: context.colors.vpGreen,
                                        shape: .circle,
                                      ),
                                      child: Icon(
                                        PhosphorIcons.plus(),
                                        color: context.colors.vpWhite,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
