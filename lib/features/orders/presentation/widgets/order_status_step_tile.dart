import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/orders/models/order_step.dart';
import 'package:vorapicks/features/orders/presentation/providers/track_order_notifier.dart';
import 'package:vorapicks/features/orders/presentation/sheets/confirm_delivery_sheet.dart';

class OrderStatusStepTile extends ConsumerWidget {
  const OrderStatusStepTile({
    required this.orderId,
    required this.step,
    required this.isLast,
    super.key,
  });

  final String orderId;
  final OrderStep step;
  final bool isLast;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(trackOrderProvider(orderId));
    final notifier = ref.read(trackOrderProvider(orderId).notifier);
    final displayOrder = state.order;

    if (displayOrder == null) return const SizedBox.shrink();

    final isStepCompleted = displayOrder.statusStep >= step.stepIndex;
    final isNextStepCompleted = displayOrder.statusStep > step.stepIndex;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Timeline Graphics
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isStepCompleted
                      ? context.colors.vpGreen
                      : context.colors.vpLightGrey,
                  border: isStepCompleted
                      ? null
                      : Border.all(color: context.colors.vpStroke),
                ),
                child: Icon(
                  isStepCompleted
                      ? PhosphorIcons.check(PhosphorIconsStyle.bold)
                      : (step.icon ?? PhosphorIcons.circle()),
                  color: isStepCompleted
                      ? context.colors.vpWhite
                      : context.colors.vpMuteText,
                  size: isStepCompleted ? 16 : 18,
                ),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isNextStepCompleted
                        ? context.colors.vpGreen
                        : context.colors.vpStroke.withValues(alpha: 0.5),
                  ),
                ),
            ],
          ),
          const Gap(16),

          // Right Details Layout
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        step.title,
                        style: context.semiBold16.copyWith(
                          fontSize: 15,
                          color: isStepCompleted
                              ? context.colors.vpTextColor
                              : context.colors.vpMuteText,
                        ),
                      ),
                      Text(
                        step.time,
                        style: context.regular12.copyWith(
                          color: context.colors.vpMuteText,
                        ),
                      ),
                    ],
                  ),
                  const Gap(4),
                  Text(
                    step.subtitle,
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                  ),
                  if (step.showConfirmButton) ...[
                    const Gap(12),
                    AppButton(
                      text: 'Confirm Delivery',
                      height: 38,
                      onPressed: () {
                        context.showBottomSheet(
                          child: ConfirmDeliverySheet(
                            orderId: displayOrder.orderId,
                            price: displayOrder.price,
                            onConfirm: () async {
                              final success = await notifier.confirmDelivery();
                              if (success && context.mounted) {
                                AppNotification.success('Delivery confirmed successfully');
                                context.router.push(
                                  DeliveryConfirmedRoute(
                                    orderid: displayOrder.orderId,
                                    price: displayOrder.price,
                                  ),
                                );
                              }
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
