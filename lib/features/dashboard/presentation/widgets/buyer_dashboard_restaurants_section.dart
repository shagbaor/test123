import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/dashboard/presentation/providers/home_notifier.dart';

class BuyerDashboardRestaurantsSection extends ConsumerWidget {
  const BuyerDashboardRestaurantsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);
    final restaurants = state.restaurants;

    if (restaurants.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Find restaurants nearby',
              style: context.semiBold20.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: context.colors.vpTextColor,
              ),
            ),
            AppButton.ghost(
              text: 'See all',
              onPressed: () {},
              width: 80,
              height: 36,
              padding: EdgeInsets.zero,
              foregroundColor: context.colors.vpSecondary,
            ),
          ],
        ),
        const Gap(16),
        ...restaurants.map(
          (restaurant) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: GestureDetector(
              onTap: () => context.router.push(
                RestaurantsRoute(restaurantid: restaurant.id),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: context.colors.vpWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: context.colors.vpStroke, width: 1.5),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 180,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              restaurant.heroImageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => ColoredBox(
                                color: context.colors.vpLightGrey,
                                child: Center(
                                  child: Icon(
                                    PhosphorIcons.forkKnife(),
                                    size: 40,
                                    color: context.colors.vpMuteText,
                                  ),
                                ),
                              ),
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
                                color: restaurant.isOpen
                                    ? context.colors.vpSecondary
                                    : context.colors.vpMuteText,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                restaurant.isOpen ? 'Open' : 'Closed',
                                style: context.semiBold16.copyWith(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: context.colors.vpWhite,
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
                                  restaurant.name,
                                  style: context.semiBold16.copyWith(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: context.colors.vpTextColor,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(PhosphorIcons.star(), color: context.colors.iconOrange, size: 16),
                                  const Gap(4),
                                  Text(
                                    '${restaurant.rating}',
                                    style: context.semiBold16.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: context.colors.vpTextColor,
                                    ),
                                  ),
                                  const Gap(2),
                                  Text(
                                    '(${restaurant.reviewCount})',
                                    style: context.regular12.copyWith(
                                      fontSize: 13,
                                      color: context.colors.vpMuteText,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const Gap(4),
                          Text(
                            restaurant.tagline,
                            style: context.regular12.copyWith(
                              fontSize: 14,
                              color: context.colors.vpMuteText,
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
                                restaurant.deliveryTimeRange,
                                style: context.regular12.copyWith(
                                  fontSize: 13,
                                  color: context.colors.vpMuteText,
                                ),
                              ),
                            ],
                          ),
                          const Gap(10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: restaurant.cuisineTags.map((tag) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: context.colors.vpGrey,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  tag,
                                  style: context.regular12.copyWith(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: context.colors.vpTextColor,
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
            ),
          ),
        ),
      ],
    );
  }
}
