import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_bottom_sheet.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/orders/presentation/providers/seller_orders_notifier.dart';

class AcceptDeclineOrderSheet extends ConsumerWidget {
  const AcceptDeclineOrderSheet({
    required this.order,
    this.isReject = false,
    super.key,
  });

  final SellerOrderData order;
  final bool isReject;

  String get actionLabel => isReject ? 'Reject' : 'Accept';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppBottomSheet(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 8,
        bottom: MediaQuery.viewPaddingOf(context).bottom + 24,
      ),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: (isReject ? context.colors.vpRed : context.colors.vpGreen)
                  .withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isReject
                  ? PhosphorIcons.xCircle()
                  : PhosphorIcons.shoppingBagOpen(),
              color: isReject ? context.colors.vpRed : context.colors.vpGreen,
              size: 28,
            ),
          ),
          const Gap(16),
          Text(
            '$actionLabel Order ${order.orderId}?',
            style: context.semiBold24.copyWith(
              color: context.colors.vpTextColor,
              fontSize: 20,
            ),
            textAlign: TextAlign.center,
          ),
          const Gap(8),
          Text(
            isReject
                ? 'Are you sure you want to reject this order from ${order.customerName}? This action cannot be undone.'
                : 'Are you sure you want to accept this order from ${order.customerName}? Confirming will notify the buyer and move the order to In Progress.',
            style: context.regular14.copyWith(
              color: context.colors.vpMuteText,
            ),
            textAlign: TextAlign.center,
          ),
          const Gap(24),
          if (isReject)
            AppButton.secondary(
              onPressed: () {
                Navigator.of(context).pop();
                ref
                    .read(sellerOrdersProvider.notifier)
                    .declineOrder(order.orderId);
                AppNotification.info('Order ${order.orderId} rejected');
              },
              backgroundColor: context.colors.vpWhite,
              borderSide: BorderSide(color: context.colors.vpRed),
              foregroundColor: context.colors.vpRed,
              text: 'Reject Order',
            )
          else
            AppButton(
              onPressed: () {
                Navigator.of(context).pop();
                ref
                    .read(sellerOrdersProvider.notifier)
                    .acceptOrder(order.orderId);
                AppNotification.success(
                  'Order ${order.orderId} accepted! Moved to In Progress',
                );
              },
              backgroundColor: context.colors.vpGreen,
              text: 'Accept Order',
            ),
          const Gap(12),
          AppButton.secondary(
            onPressed: () => Navigator.of(context).pop(),
            backgroundColor: context.colors.vpWhite,
            text: 'Cancel',
          ),
        ],
      ),
    );
  }
}
