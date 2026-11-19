import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';
import 'package:vorapicks/features/cart/presentation/providers/split_bill_notifier.dart';
import 'package:vorapicks/features/cart/presentation/widgets/split_setup_view.dart';
import 'package:vorapicks/features/cart/presentation/widgets/split_summary_view.dart';

class SplitBillSheet extends ConsumerWidget {
  const SplitBillSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartState = ref.watch(cartProvider);
    final cart = cartState.cart;
    if (cart == null) {
      return const AppBottomSheet(
        title: 'Split the Bill',
        child: Center(
          child: Text('Your cart is empty.'),
        ),
      );
    }

    final state = ref.watch(splitBillDraftProvider);

    return AppBottomSheet(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ).copyWith(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: context.colors.vpGreenLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                width: 36,
                height: 36,
                child: Icon(
                  PhosphorIcons.users(PhosphorIconsStyle.fill),
                  color: context.colors.vpGreen,
                  size: 20,
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Split the Bill',
                      style: context.semiBold16.copyWith(fontSize: 18),
                    ),
                    Text(
                      'Total: ${cart.total.formatted}',
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(
                  PhosphorIcons.x(),
                  color: context.colors.vpTextColor,
                ),
              ),
            ],
          ),
          const Gap(20),

          if (!state.isReviewMode)
            const SplitSetupView()
          else
            const SplitSummaryView(),

          const Gap(20),
        ],
      ),
    );
  }
}
