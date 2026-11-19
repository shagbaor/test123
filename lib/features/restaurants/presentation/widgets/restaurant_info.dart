import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/restaurants/models/restaurant.dart';

class RestaurantInfo extends StatelessWidget {
  const RestaurantInfo({required this.restaurant, super.key});

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Restaurant Name
          Text(
            restaurant.name,
            style: context.semiBold24.copyWith(
              fontSize: 22,
              color: context.colors.vpTextColor,
            ),
            textAlign: TextAlign.center,
          ),
          const Gap(6),
          // Verified & Open status row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (restaurant.isVerified) ...[
                Icon(
                  PhosphorIcons.sealCheck(PhosphorIconsStyle.fill),
                  color: context.colors.walletGreen,
                  size: 18,
                ),
                const Gap(4),
                Text(
                  'Verified',
                  style: context.semiBold14.copyWith(
                    fontSize: 13,
                    color: context.colors.walletGreen,
                  ),
                ),
                const Gap(4),
                Icon(
                  PhosphorIcons.info(),
                  color: context.colors.vpMuteText,
                  size: 13,
                ),
                const Gap(10),
                Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: context.colors.vpMuteText,
                    shape: BoxShape.circle,
                  ),
                ),
                const Gap(10),
              ],
              Text(
                restaurant.openingHours,
                style: context.regular14.copyWith(
                  fontSize: 13,
                  color: context.colors.vpMuteText,
                ),
              ),
              const Gap(2),
              Icon(
                PhosphorIcons.caretRight(),
                color: context.colors.vpMuteText,
                size: 14,
              ),
            ],
          ),
          const Gap(18),
          // Summary Metrics Card (Delivery Fee | Prep Time | Ratings)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              color: context.colors.vpWhite,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: context.colors.vpStroke,
                width: 1,
              ),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  // Delivery Fee
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Delivery Fee',
                              style: context.regular12.copyWith(
                                fontSize: 11,
                                color: context.colors.vpMuteText,
                              ),
                            ),
                            const Gap(3),
                            Icon(
                              PhosphorIcons.info(),
                              color: context.colors.vpMuteText,
                              size: 11,
                            ),
                          ],
                        ),
                        const Gap(4),
                        Text(
                          restaurant.deliveryFee.formatted,
                          style: context.semiBold16.copyWith(
                            fontSize: 13,
                            color: context.colors.vpTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    color: context.colors.vpStroke,
                  ),
                  // Preparation Time
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Preparation time',
                          style: context.regular12.copyWith(
                            fontSize: 11,
                            color: context.colors.vpMuteText,
                          ),
                        ),
                        const Gap(4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              PhosphorIcons.clock(),
                              size: 13,
                              color: context.colors.vpTextColor,
                            ),
                            const Gap(4),
                            Text(
                              restaurant.prepTimeRange,
                              style: context.semiBold16.copyWith(
                                fontSize: 13,
                                color: context.colors.vpTextColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    color: context.colors.vpStroke,
                  ),
                  // Ratings
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'Ratings',
                          style: context.regular12.copyWith(
                            fontSize: 11,
                            color: context.colors.vpMuteText,
                          ),
                        ),
                        const Gap(4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              PhosphorIcons.star(PhosphorIconsStyle.fill),
                              color: context.colors.iconOrange,
                              size: 13,
                            ),
                            const Gap(4),
                            Text(
                              '${restaurant.rating}',
                              style: context.semiBold16.copyWith(
                                fontSize: 13,
                                color: context.colors.vpTextColor,
                              ),
                            ),
                            const Gap(2),
                            Text(
                              '(${restaurant.reviewCount})',
                              style: context.regular12.copyWith(
                                fontSize: 11,
                                color: context.colors.vpMuteText,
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
          ),
          const Gap(14),
          // Promo Offer Banner Card
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFFFE082),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Color(0xFF1B4D3E),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    PhosphorIcons.gift(PhosphorIconsStyle.fill),
                    color: const Color(0xFFFFD54F),
                    size: 16,
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: Text(
                    'Get rice and Hot Pepper Chicken for just ₦4,500',
                    style: context.semiBold14.copyWith(
                      fontSize: 13,
                      color: context.colors.vpTextColor,
                    ),
                  ),
                ),
                Icon(
                  PhosphorIcons.info(),
                  color: context.colors.vpMuteText,
                  size: 14,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
