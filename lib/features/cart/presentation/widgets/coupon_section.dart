import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/features/cart/presentation/providers/cart_notifier.dart';

class CouponSection extends ConsumerWidget {
  const CouponSection({required this.couponController, super.key});

  final TextEditingController couponController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(cartProvider);
    final notifier = ref.read(cartProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: AppTextField(
                controller: couponController,
                hint: 'Enter coupon code',
                onChanged: notifier.updateCouponCode,
              ),
            ),
            const Gap(12),
            SizedBox(
              width: 100,
              child: AppButton.secondary(
                text: 'Apply',
                isLoading: state.isApplyingCoupon,
                onPressed: state.couponCode.trim().isEmpty
                    ? null
                    : notifier.applyCoupon,
              ),
            ),
          ],
        ),
        if (state.couponError != null) ...[
          const Gap(8),
          Text(
            state.couponError!,
            style: context.regular12.copyWith(color: context.colors.vpRed),
          ),
        ],
      ],
    );
  }
}
