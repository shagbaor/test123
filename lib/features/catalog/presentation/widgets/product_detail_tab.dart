import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/catalog/models/catalog_state.dart';
import 'package:vorapicks/features/catalog/presentation/providers/catalog_notifier.dart';

class ProductDetailTabBar extends ConsumerWidget {
  const ProductDetailTabBar({required this.productId, super.key});
  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.colors.vpLightGrey,
        borderRadius: BorderRadius.circular(18),
      ),
      child: TabBar(
        onTap: (index) {
          final tab = index == 0 ? ProductTab.description : ProductTab.reviews;
          ref.read(catalogProvider(productId).notifier).selectTab(tab);
        },
        indicator: BoxDecoration(
          color: context.colors.vpWhite,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        splashBorderRadius: BorderRadius.circular(18),
        dividerColor: Colors.transparent,
        labelColor: context.colors.vpTextColor,
        unselectedLabelColor: context.colors.vpMuteText,
        labelStyle: context.medium16.copyWith(fontSize: 14),
        unselectedLabelStyle: context.medium16.copyWith(
          fontSize: 14,
        ),
        tabs: const [
          Tab(text: 'Description'),
          Tab(text: 'Reviews'),
        ],
      ),
    );
  }
}
