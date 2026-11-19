import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class RestaurantListItem extends StatelessWidget {
  const RestaurantListItem({
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.reviewsCount,
    required this.deliveryTime,
    required this.isOpen,
    required this.tags,
    super.key,
  });

  final String name;
  final String cuisine;
  final double rating;
  final int reviewsCount;
  final String deliveryTime;
  final bool isOpen;
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.navigateTo(ProductDetailRoute(productId: 'dsd')),
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.vpWhite,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: context.colors.vpStroke,
            width: 1.5,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 160,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Assets.images.vendorPlaceholder.image(
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isOpen
                            ? context.colors.vpSecondary
                            : context.colors.vpMuteText,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        isOpen ? 'Open' : 'Closed',
                        style: context.semiBold16.copyWith(
                          color: context.colors.vpWhite,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: context.semiBold16.copyWith(
                            color: context.colors.vpTextColor,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            PhosphorIcons.star(),
                            color: context.colors.iconOrange,
                            size: 16,
                          ),
                          const Gap(4),
                          Text(
                            '$rating',
                            style: context.semiBold16.copyWith(
                              color: context.colors.vpTextColor,
                              fontSize: 13,
                            ),
                          ),
                          const Gap(2),
                          Text(
                            '($reviewsCount)',
                            style: context.regular12.copyWith(
                              color: context.colors.vpMuteText,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    cuisine,
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                      fontSize: 13,
                    ),
                  ),
                  const Gap(10),
                  Row(
                    children: [
                      Icon(
                        PhosphorIcons.clock(),
                        size: 14,
                        color: context.colors.vpMuteText,
                      ),
                      const Gap(4),
                      Text(
                        deliveryTime,
                        style: context.regular12.copyWith(
                          color: context.colors.vpMuteText,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const Gap(10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: tags.map((tag) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.vpGrey,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          tag,
                          style: context.regular12.copyWith(
                            color: context.colors.vpTextColor,
                            fontSize: 11,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
