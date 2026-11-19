import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_shimmer.dart';
import 'package:vorapicks/features/catalog/presentation/providers/catalog_notifier.dart';

class ProductDetailHeader extends ConsumerWidget {
  const ProductDetailHeader({required this.productId, super.key});
  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(catalogProvider(productId));
    final notifier = ref.read(catalogProvider(productId).notifier);

    final images = state.images;
    final selectedImageIndex = state.selectedImageIndex < images.length
        ? state.selectedImageIndex
        : 0;

    final isLoading = state.isLoading;

    return Column(
      children: [
        if (isLoading)
          const AppShimmer(
            child: ShimmerBox(
              width: double.infinity,
              height: 300,
              borderRadius: 0,
            ),
          )
        else
          Stack(
            children: [
              Image.asset(
                images[selectedImageIndex],
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.4),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.4],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    spacing: 12,
                    children: [
                      for (int i = 0; i < images.length; i++)
                        GestureDetector(
                          onTap: () => notifier.selectImage(i),
                          child: Opacity(
                            opacity: i == selectedImageIndex ? 1.0 : 0.4,
                            child: Container(
                              decoration: BoxDecoration(
                                color: context.colors.vpWhite,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              clipBehavior: Clip.antiAlias,
                              padding: const EdgeInsets.all(3),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(7),
                                child: SizedBox(
                                  height: 50,
                                  width: 50,
                                  child: Image.asset(
                                    images[i],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}
