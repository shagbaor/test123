import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/catalog/presentation/providers/catalog_notifier.dart';

class ProductQuantitySelector extends ConsumerWidget {
  const ProductQuantitySelector({required this.productId, super.key});

  final String productId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalogState = ref.watch(catalogProvider(productId));
    final catalogNotifier = ref.read(catalogProvider(productId).notifier);

    final quantity = catalogState.quantity;
    final showMinus = quantity > 1;

    return Row(
      children: [
        Flexible(
          fit: .tight,
          child: Text(
            'Quantity',
            style: context.regular14.copyWith(
              fontWeight: .w600,
            ),
          ),
        ),

        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: context.colors.vpLightGrey,
          ),
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showMinus) ...[
                GestureDetector(
                  onTap: catalogNotifier.decrementQuantity,
                  child: Icon(
                    PhosphorIconsBold.minus,
                    size: 16,
                    color: context.colors.vpTextColor,
                  ),
                ),
                const Gap(6),
              ],
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  '$quantity',
                  style: context.regular14.copyWith(
                    fontWeight: .w700,
                  ),
                ),
              ),
              const Gap(6),
              GestureDetector(
                onTap: catalogNotifier.incrementQuantity,
                child: Icon(
                  PhosphorIconsBold.plus,
                  size: 16,
                  color: context.colors.vpTextColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
