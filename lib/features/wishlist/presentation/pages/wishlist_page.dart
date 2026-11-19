import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';
import 'package:vorapicks/core/widget/empty_state_widget.dart';
import 'package:vorapicks/features/wishlist/presentation/providers/wishlist_notifier.dart';

@RoutePage()
class WishlistPage extends ConsumerStatefulWidget {
  const WishlistPage({super.key});

  @override
  ConsumerState<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends ConsumerState<WishlistPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(wishlistProvider.notifier).refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(wishlistProvider);
    final notifier = ref.read(wishlistProvider.notifier);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(55),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wishlist',
                        style: context.semiBold20.copyWith(
                          color: context.colors.vpTextColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Gap(2),
                      Text(
                        '${state.products.length} Items saved',
                        style: context.regular12.copyWith(
                          color: context.colors.vpMuteText,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  PhosphorIcons.heart(PhosphorIconsStyle.fill),
                  color: context.colors.vpRed,
                  size: 24,
                ),
              ],
            ),
            const Gap(24),

            // Wishlist Content
            if (state.isLoading && state.products.isEmpty)
              Expanded(
                child: AppShimmer(
                  child: ListView.builder(
                    itemCount: 3,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Container(
                        height: 104,
                        decoration: BoxDecoration(
                          color: context.colors.vpWhite,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: context.colors.vpStroke),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            else if (state.products.isEmpty)
              Expanded(
                child: EmptyStateWidget(
                  icon: PhosphorIcons.heart(),
                  title: 'No Saved Products',
                  subtitle:
                      'Tap the heart icon on any product to save it here.',
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: state.products.length,
                  padding: .zero,
                  itemBuilder: (context, index) {
                    final product = state.products[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: GestureDetector(
                        onTap: () => context.router.push(
                          ProductDetailRoute(productId: product.id),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: context.colors.vpWhite,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: context.colors.vpStroke),
                          ),
                          child: Row(
                            children: [
                              // Product Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  product.images.first,
                                  width: 64,
                                  height: 64,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stack) =>
                                      Container(
                                        width: 64,
                                        height: 64,
                                        color: context.colors.vpLightGrey,
                                        child: Icon(
                                          PhosphorIcons.image(),
                                          color: context.colors.vpMuteText,
                                        ),
                                      ),
                                ),
                              ),
                              const Gap(16),

                              // Product Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (product.vendorName.isNotEmpty) ...[
                                      Text(
                                        product.vendorName,
                                        style: context.regular12.copyWith(
                                          color: context.colors.vpMuteText,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const Gap(2),
                                    ],
                                    Text(
                                      product.name,
                                      style: context.regular14.copyWith(
                                        fontWeight: .w500,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const Gap(6),
                                    Text(
                                      product.price.formatted,
                                      style: context.regular14.copyWith(
                                        color: context.colors.vpGreen,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Heart Outline Button
                              GestureDetector(
                                onTap: () =>
                                    notifier.toggleFavorite(product.id),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  child: Icon(
                                    PhosphorIconsFill.heart,
                                    color: context.colors.vpRed,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
