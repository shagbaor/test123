import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/orders/models/order_placement_result.dart';

class OrderPlacedContent extends StatelessWidget {
  const OrderPlacedContent({
    required this.result,
    required this.isRedirecting,
    super.key,
  });

  final OrderPlacementResult result;
  final bool isRedirecting;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: context.colors.vpGreenLight,
                shape: BoxShape.circle,
              ),
              child: Icon(
                PhosphorIcons.checkCircle(),
                color: context.colors.vpGreen,
                size: 48,
              ),
            ),
            const Gap(24),
            Text(
              'Order Placed',
              style: context.semiBold24.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: context.colors.vpTextColor,
              ),
            ),
            const Gap(12),
            Text(
              result.escrowMessage,
              style: context.regular14.copyWith(
                fontSize: 14,
                color: context.colors.vpMuteText,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: context.colors.vpLightGrey,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Text(
                    'Order ID',
                    style: context.regular14.copyWith(
                      fontSize: 14,
                      color: context.colors.vpMuteText,
                    ),
                  ),
                  const Gap(8),
                  Expanded(
                    child: Text(
                      result.orderId,
                      style: context.semiBold16.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: context.colors.vpTextColor,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: result.orderId));
                      AppNotification.success('Order ID copied');
                    },
                    child: Icon(
                      PhosphorIcons.copy(),
                      size: 18,
                      color: context.colors.vpMuteText,
                    ),
                  ),
                ],
              ),
            ),
            const Gap(16),
            if (isRedirecting)
              Text(
                'Redirecting to tracking...',
                style: context.regular12.copyWith(
                  fontSize: 12,
                  color: context.colors.vpMuteText,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
