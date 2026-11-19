import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/restaurants/models/restaurant.dart';

class MenuItemCard extends StatelessWidget {
  const MenuItemCard({
    required this.item,
    required this.onTap,
    required this.onAdd,
    super.key,
  });

  final RestaurantMenuItem item;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final bool isAvailable = item.isAvailable;
    final Color textColor = isAvailable
        ? context.colors.vpTextColor
        : context.colors.vpTextColor.withValues(alpha: 0.4);
    final Color descriptionColor = isAvailable
        ? context.colors.vpMuteText
        : context.colors.vpMuteText.withValues(alpha: 0.4);

    return GestureDetector(
      onTap: isAvailable ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: context.colors.vpWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.colors.vpStroke,
            width: 1.0,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Side: Name, Description, Prep Time, Price
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: context.semiBold16.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(4),
                  Text(
                    item.description,
                    style: context.regular12.copyWith(
                      fontSize: 13,
                      color: descriptionColor,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const Gap(8),
                  Row(
                    children: [
                      Icon(
                        PhosphorIcons.clock(),
                        size: 13,
                        color: descriptionColor,
                      ),
                      const Gap(4),
                      Text(
                        '${item.prepTimeMinutes} min',
                        style: context.regular12.copyWith(
                          fontSize: 12,
                          color: descriptionColor,
                        ),
                      ),
                    ],
                  ),
                  const Gap(12),
                  Text(
                    item.price.formatted,
                    style: context.semiBold16.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
            const Gap(14),
            // Right Side: Image + Add Button Container
            SizedBox(
              width: 110,
              child: Column(
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: AspectRatio(
                          aspectRatio: 1.2,
                          child: Image.asset(
                            item.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => ColoredBox(
                              color: context.colors.vpLightGrey,
                              child: Center(
                                child: Icon(
                                  PhosphorIcons.forkKnife(),
                                  size: 28,
                                  color: context.colors.vpMuteText,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (item.isPopular)
                        Positioned(
                          top: 6,
                          left: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: context.colors.iconOrange,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'Popular',
                              style: context.semiBold16.copyWith(
                                fontSize: 9,
                                fontWeight: FontWeight.w700,
                                color: context.colors.vpWhite,
                              ),
                            ),
                          ),
                        ),
                      if (!isAvailable)
                        Positioned.fill(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: ColoredBox(
                              color: Colors.white.withValues(alpha: 0.7),
                              child: Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'Unavailable',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const Gap(6),
                  if (isAvailable)
                    GestureDetector(
                      onTap: onAdd,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: context.colors.walletGreenBg,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: context.colors.walletGreen.withValues(alpha: 0.3),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Add',
                              style: context.semiBold14.copyWith(
                                fontSize: 13,
                                color: context.colors.walletGreen,
                              ),
                            ),
                            const Gap(4),
                            Icon(
                              PhosphorIcons.plus(PhosphorIconsStyle.bold),
                              color: context.colors.walletGreen,
                              size: 13,
                            ),
                          ],
                        ),
                      ),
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
