import 'dart:io';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/catalog/models/seller_product.dart';

class SellerProductCard extends StatelessWidget {
  const SellerProductCard({
    required this.product,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final SellerProduct product;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 88,
                  height: 88,
                  child: _buildImage(context),
                ),
              ),
              Positioned(
                top: 6,
                left: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: product.status == 'Popular'
                        ? context.colors.walletOrange
                        : (product.status == 'Live'
                            ? context.colors.vpRed
                            : context.colors.vpIconColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    product.status,
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpWhite,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const Gap(14),
          Expanded(
            child: SizedBox(
              height: 88,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.title,
                        style: context.semiBold16.copyWith(
                          color: context.colors.vpTextColor,
                          fontSize: 15,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Gap(2),
                      Text(
                        product.category,
                        style: context.regular12.copyWith(
                          color: context.colors.vpMuteText,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '₦${_formatCurrency(product.price)}',
                        style: context.semiBold16.copyWith(
                          color: context.colors.vpTextColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: onEdit,
                            child: Row(
                              children: [
                                Text(
                                  'Edit',
                                  style: context.regular12.copyWith(
                                    color: context.colors.vpMuteText,
                                    fontSize: 12,
                                  ),
                                ),
                                const Gap(3),
                                Icon(
                                  PhosphorIcons.pencilSimple(),
                                  size: 14,
                                  color: context.colors.vpIconColor,
                                ),
                              ],
                            ),
                          ),
                          const Gap(12),
                          InkWell(
                            onTap: onDelete,
                            child: Row(
                              children: [
                                Text(
                                  'Delete',
                                  style: context.regular12.copyWith(
                                    color: context.colors.vpMuteText,
                                    fontSize: 12,
                                  ),
                                ),
                                const Gap(3),
                                Icon(
                                  PhosphorIcons.trash(),
                                  size: 14,
                                  color: context.colors.vpRed,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    final asset = product.imageAsset;
    if (asset == null || asset.isEmpty) {
      return _imageFallback(context);
    }
    if (asset.startsWith('assets/')) {
      return Image.asset(
        asset,
        fit: BoxFit.cover,
        errorBuilder: (ctx, err, stack) => _imageFallback(context),
      );
    }
    final file = File(asset);
    if (file.existsSync()) {
      return Image.file(
        file,
        fit: BoxFit.cover,
        errorBuilder: (ctx, err, stack) => _imageFallback(context),
      );
    }
    return _imageFallback(context);
  }

  Widget _imageFallback(BuildContext context) {
    return ColoredBox(
      color: context.colors.vpInputBg,
      child: Center(
        child: Icon(
          PhosphorIcons.plant(),
          color: context.colors.vpGreen,
          size: 32,
        ),
      ),
    );
  }

  String _formatCurrency(double amount) {
    return amount.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (match) => '${match[1]},',
        );
  }
}
