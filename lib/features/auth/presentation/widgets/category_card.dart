import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    required this.title,
    required this.description,
    required this.badgeLabel,
    required this.badgeIcon,
    required this.asset,
    required this.isSelected,
    required this.onTap,
    required this.bottomDetails,
    super.key,
  });

  final String title;
  final String description;
  final String badgeLabel;
  final IconData badgeIcon;
  final AssetGenImage asset;
  final bool isSelected;
  final VoidCallback onTap;
  final List<DetailItem> bottomDetails;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 190,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(27),
          border: Border.all(
            color: isSelected ? context.colors.vpSecondary : Colors.transparent,
            width: 3,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          clipBehavior: .hardEdge,
          child: Stack(
            children: [
              Positioned.fill(
                child: asset.image(
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.2),
                        Colors.black.withValues(alpha: 0.75),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(100),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                badgeIcon,
                                color: Colors.white,
                                size: 14,
                              ),
                              const Gap(6),
                              Text(
                                badgeLabel,
                                style: context.semiBold16.copyWith(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      title,
                      style: context.semiBold24.copyWith(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                    const Gap(6),
                    Text(
                      description,
                      style: context.regular12.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12.5,
                        height: 1.35,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Gap(12),
                    Row(
                      children: bottomDetails.map((detail) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: Row(
                            children: [
                              Icon(
                                detail.icon,
                                color: detail.color ?? context.colors.vpAccent,
                                size: 14,
                              ),
                              const Gap(4),
                              Text(
                                detail.label,
                                style: context.regular12.copyWith(
                                  color: Colors.white.withValues(alpha: 0.85),
                                  fontSize: 11,
                                ),
                              ),
                            ],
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
    );
  }
}

class DetailItem {
  const DetailItem({
    required this.icon,
    required this.label,
    this.color,
  });
  final IconData icon;
  final String label;
  final Color? color;
}
