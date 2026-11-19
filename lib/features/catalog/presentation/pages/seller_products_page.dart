import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/core/widget/unfocus_wrapper.dart';
import 'package:vorapicks/features/catalog/models/seller_product.dart';
import 'package:vorapicks/features/catalog/presentation/providers/seller_products_notifier.dart';
import 'package:vorapicks/features/catalog/presentation/sheets/add_product_sheet.dart';
import 'package:vorapicks/features/catalog/presentation/sheets/delete_product_sheet.dart';
import 'package:vorapicks/features/catalog/presentation/widgets/seller_product_card.dart';

@RoutePage()
class SellerProductsPage extends ConsumerStatefulWidget {
  const SellerProductsPage({super.key});

  @override
  ConsumerState<SellerProductsPage> createState() => _SellerProductsPageState();
}

class _SellerProductsPageState extends ConsumerState<SellerProductsPage> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openAddProductSheet([SellerProduct? product]) {
    context.showBottomSheet(child: AddProductSheet(productToEdit: product));
  }

  void _openDeleteProductSheet(String id, String title) {
    context.showBottomSheet(
      child: DeleteProductSheet(
        productTitle: title,
        onConfirmDelete: () {
          ref.read(sellerProductsProvider.notifier).deleteProduct(id);
          AppNotification.success('Product "$title" deleted successfully');
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(sellerProductsProvider);
    final notifier = ref.read(sellerProductsProvider.notifier);

    return UnfocusWrapper(
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Products',
                      style: context.semiBold24.copyWith(
                        color: context.colors.vpTextColor,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      '${state.totalCount} products total',
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                    const Gap(20),
                    Container(
                      height: 46,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: context.colors.vpInputBg,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            PhosphorIcons.magnifyingGlass(),
                            size: 20,
                            color: context.colors.vpIconColor,
                          ),
                          const Gap(10),
                          Expanded(
                            child: TextField(
                              controller: _searchController,
                              onChanged: notifier.setSearchQuery,
                              style: context.regular14.copyWith(
                                color: context.colors.vpTextColor,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Search products',
                                hintStyle: context.regular14.copyWith(
                                  color: context.colors.vpMuteText,
                                ),
                                border: InputBorder.none,
                                isDense: true,
                              ),
                            ),
                          ),
                          Icon(
                            PhosphorIcons.slidersHorizontal(),
                            size: 20,
                            color: context.colors.vpIconColor,
                          ),
                        ],
                      ),
                    ),
                    const Gap(16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterPill(
                            label: 'All',
                            count: state.totalCount,
                            isSelected: state.filter == 'all',
                            onTap: () => notifier.setFilter('all'),
                          ),
                          const Gap(10),
                          _FilterPill(
                            label: 'Published',
                            count: state.publishedCount,
                            isSelected: state.filter == 'published',
                            onTap: () => notifier.setFilter('published'),
                          ),
                          const Gap(10),
                          _FilterPill(
                            label: 'Draft',
                            count: state.draftCount,
                            isSelected: state.filter == 'draft',
                            onTap: () => notifier.setFilter('draft'),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  itemCount: state.filteredProducts.length,
                  separatorBuilder: (_, _) => const Gap(12),
                  itemBuilder: (context, index) {
                    final product = state.filteredProducts[index];
                    return SellerProductCard(
                      product: product,
                      onEdit: () => _openAddProductSheet(product),
                      onDelete: () =>
                          _openDeleteProductSheet(product.id, product.title),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: AppButton(
                  onPressed: _openAddProductSheet,
                  backgroundColor: context.colors.vpInputBg,
                  foregroundColor: context.colors.vpTextColor,
                  icon: Icon(
                    PhosphorIcons.plus(),
                    color: context.colors.vpTextColor,
                    size: 20,
                  ),
                  text: 'Add Product',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? context.colors.vpGreen : context.colors.vpInputBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: context.semiBold16.copyWith(
                color: isSelected
                    ? context.colors.vpWhite
                    : context.colors.vpMuteText,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
            const Gap(6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: isSelected
                    ? context.colors.vpWhite.withValues(alpha: 0.25)
                    : context.colors.vpWhite,
                shape: BoxShape.circle,
              ),
              child: Text(
                '$count',
                style: context.semiBold16.copyWith(
                  color: isSelected
                      ? context.colors.vpWhite
                      : context.colors.vpMuteText,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
