import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/models/money.dart';
import 'package:vorapicks/features/restaurants/presentation/providers/restaurants_notifier.dart';

class ViewOrderBar extends ConsumerWidget {
  const ViewOrderBar({
    required this.restaurantId,
    super.key,
  });

  final String restaurantId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(restaurantsProvider(restaurantId));
    final total = state.cartTotal is Money
        ? (state.cartTotal as Money).formatted
        : '';

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: context.colors.vpGreen,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                shape: BoxShape.circle,
              ),
              child: Text(
                '${state.cartItemCount}',
                style: context.semiBold16.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: context.colors.vpGreen,
                ),
              ),
            ),
            const Gap(12),
            Expanded(
              child: Text(
                'View Order',
                style: context.semiBold16.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: context.colors.vpWhite,
                ),
              ),
            ),
            Text(
              total,
              style: context.semiBold16.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: context.colors.vpWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
