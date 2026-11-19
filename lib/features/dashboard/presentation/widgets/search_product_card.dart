import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/catalog/models/product.dart';

class SearchProductCard extends StatelessWidget {
  const SearchProductCard({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return GestureDetector(
      onTap: () {
        // TODO(navigate): Wire product detail navigation
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: colors.vpWhite,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: colors.vpStroke),
          ),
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
                          color: colors.vpLightGrey,
                          child: Center(
                            child: Icon(
                              PhosphorIcons.image(),
                              color: colors.vpMuteText,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: colors.vpWhite.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          PhosphorIcons.heart(),
                          size: 16,
                          color: colors.vpMuteText,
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
                            fontSize: 12,
                            color: colors.vpMuteText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const Gap(2),
                      ],
                      Text(
                        product.name,
                        style: context.semiBold16.copyWith(
                          fontSize: 15,
                          color: colors.vpTextColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Gap(4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.price.formatted,
                                style: context.semiBold16.copyWith(
                                  fontSize: 15,
                                  color: colors.vpGreen,
                                ),
                              ),
                              Text(
                                product.unitLabel,
                                style: context.regular12.copyWith(
                                  fontSize: 11,
                                  color: colors.vpMuteText,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: colors.vpGreen,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              PhosphorIcons.plus(),
                              color: colors.vpWhite,
                              size: 18,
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
      ),
    );
  }
}
