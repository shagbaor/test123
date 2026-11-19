import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';

class CartItemCard extends ConsumerWidget {
  const CartItemCard({
    required this.itemId,
    super.key,
  });

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(cartProvider);
    final cart = state.cart;
    if (cart == null) return const SizedBox.shrink();

    final item = cart.items.where((i) => i.id == itemId).firstOrNull;
    if (item == null) return const SizedBox.shrink();

    final notifier = ref.read(cartProvider.notifier);
    final isUpdating = state.isUpdating;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: 64,
              height: 64,
              child: Image.asset(item.productImage, fit: BoxFit.cover),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.vendorName,
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
                const Gap(2),
                Text(
                  item.productName,
                  style: context.regular14.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Gap(4),
                Text(
                  item.lineTotal.formatted,
                  style: context.regular14.copyWith(
                    fontWeight: FontWeight.w500,
                    color: context.colors.vpGreen,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: isUpdating ? null : () => notifier.removeItem(item.id),
                icon: Icon(
                  PhosphorIcons.trash(),
                  color: context.colors.vpRed,
                  size: 16,
                ),
                constraints: const BoxConstraints(),
              ),
              const Gap(4),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: context.colors.vpLightGrey,
                ),
                padding: const EdgeInsets.all(6),
                child: Row(
                  children: [
                    if (item.quantity > 1) ...[
                      GestureDetector(
                        onTap: isUpdating ? null : () => notifier.updateQuantity(item.id, -1),
                        child: Icon(
                          PhosphorIcons.minus(),
                          size: 14,
                          color: context.colors.vpTextColor,
                        ),
                      ),
                      const Gap(6),
                    ],
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '${item.quantity}',
                        style: context.regular14,
                      ),
                    ),
                    const Gap(6),
                    GestureDetector(
                      onTap: isUpdating ? null : () => notifier.updateQuantity(item.id, 1),
                      child: Icon(
                        PhosphorIcons.plus(),
                        size: 14,
                        color: context.colors.vpTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
