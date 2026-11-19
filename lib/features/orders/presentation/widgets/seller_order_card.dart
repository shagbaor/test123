import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';
import 'package:vorapicks/features/messages/presentation/providers/messages_notifier.dart';
import 'package:vorapicks/features/orders/presentation/providers/seller_orders_notifier.dart';
import 'package:vorapicks/features/orders/presentation/sheets/accept_decline_order_sheet.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class SellerOrderCard extends ConsumerWidget {
  const SellerOrderCard({
    required this.order,
    super.key,
  });

  final SellerOrderData order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canContactCustomer = order.isAccepted;

    Future<void> openCustomerChat() async {
      final customerId = order.customerId;
      if (customerId == null) {
        AppNotification.error('This order has no messaging participant yet.');
        return;
      }

      final session = await ref
          .read(messagesProvider.notifier)
          .ensureChatSession(
            participantId: customerId,
            name: order.customerName,
            partnerRole: PartnerRole.buyer,
            avatarUrl: order.customerAvatar ?? '',
          );
      if (!context.mounted) return;
      if (session == null) {
        AppNotification.error(
          'Unable to start this conversation. Please try again.',
        );
        return;
      }

      context.tabsRouter.setActiveIndex(3);
      await context.router.root.push(ChatDetailsRoute(sessionId: session.id));
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.colors.vpStroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    order.orderId,
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Gap(2),
                  Text(
                    '${order.time} • Escrow Protected',
                    style: context.regular12.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: order.status == SellerOrderStatus.declined
                      ? context.colors.vpRed.withValues(alpha: 0.12)
                      : (order.status == SellerOrderStatus.completed
                            ? context.colors.vpGreen.withValues(alpha: 0.12)
                            : context.colors.walletAmberBg),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  order.statusDisplayLabel,
                  style: context.semiBold16.copyWith(
                    color: order.status == SellerOrderStatus.declined
                        ? context.colors.vpRed
                        : (order.status == SellerOrderStatus.completed
                              ? context.colors.vpGreen
                              : context.colors.walletBrown),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  width: 44,
                  height: 44,
                  child: Image.asset(
                    order.customerAvatar ?? Assets.images.avatar.path,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => ColoredBox(
                      color: context.colors.vpInputBg,
                      child: Icon(
                        PhosphorIcons.user(),
                        color: context.colors.vpIconColor,
                      ),
                    ),
                  ),
                ),
              ),
              const Gap(12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.customerName,
                      style: context.semiBold16.copyWith(
                        color: context.colors.vpTextColor,
                        fontSize: 15,
                      ),
                    ),
                    const Gap(2),
                    Text(
                      order.customerLocation,
                      style: context.regular12.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                  ],
                ),
              ),
              if (canContactCustomer)
                Row(
                  children: [
                    InkWell(
                      onTap: openCustomerChat,
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: context.colors.vpGreenLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          PhosphorIcons.chatCircle(),
                          color: context.colors.vpGreen,
                          size: 20,
                        ),
                      ),
                    ),
                    const Gap(8),
                    InkWell(
                      onTap: () {
                        AppNotification.info(
                          'Calling ${order.customerName} is coming soon.',
                        );
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: context.colors.walletOrangeBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          PhosphorIcons.phone(),
                          color: context.colors.walletOrange,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: order.items.take(2).map((item) {
              return Container(
                margin: const EdgeInsets.only(right: 8),
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: context.colors.vpInputBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    item.imageAsset ?? Assets.images.tomato1.path,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      PhosphorIcons.plant(),
                      color: context.colors.vpGreen,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const Gap(12),
          Column(
            children: order.items.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${item.title} × ${item.quantity} ${item.unit}',
                      style: context.regular14.copyWith(
                        color: context.colors.vpTextColor.withValues(
                          alpha: 0.8,
                        ),
                        fontSize: 13,
                      ),
                    ),
                    Text(
                      '₦${item.price}',
                      style: context.semiBold16.copyWith(
                        color: context.colors.vpTextColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    PhosphorIcons.shieldCheck(),
                    color: context.colors.vpGreen,
                    size: 18,
                  ),
                  const Gap(6),
                  Text(
                    'Escrow Protected',
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpGreen,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                '₦${order.totalAmount}',
                style: context.semiBold16.copyWith(
                  color: context.colors.vpTextColor,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const Gap(16),
          if (order.status == SellerOrderStatus.newOrder)
            Row(
              children: [
                Expanded(
                  child: AppButton.secondary(
                    onPressed: () {
                      context.showBottomSheet(
                        child: AcceptDeclineOrderSheet(
                          order: order,
                          isReject: true,
                        ),
                      );
                    },
                    backgroundColor: context.colors.vpWhite,
                    borderSide: BorderSide(color: context.colors.vpRed),
                    foregroundColor: context.colors.vpRed,
                    text: 'Reject',
                  ),
                ),
                const Gap(12),
                Expanded(
                  child: AppButton(
                    onPressed: () {
                      context.showBottomSheet(
                        child: AcceptDeclineOrderSheet(order: order),
                      );
                    },
                    backgroundColor: context.colors.vpGreen,
                    text: 'Accept Order',
                  ),
                ),
              ],
            )
          else if (order.status == SellerOrderStatus.declined)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: context.colors.vpRed.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: context.colors.vpRed.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    PhosphorIcons.xCircle(),
                    color: context.colors.vpRed,
                    size: 18,
                  ),
                  const Gap(8),
                  Text(
                    'Declined',
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpRed,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
          else if (order.status == SellerOrderStatus.inProgress)
            AppButton(
              onPressed: () {
                ref
                    .read(sellerOrdersProvider.notifier)
                    .markAsReady(order.orderId);
                AppNotification.success(
                  'Order ${order.orderId} marked as Ready for Pickup!',
                );
              },
              backgroundColor: context.colors.vpGreen,
              text: 'Mark as Ready for Pickup',
            )
          else if (order.status == SellerOrderStatus.ready)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: context.colors.walletAmberBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: context.colors.walletOrange.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    PhosphorIcons.clock(),
                    color: context.colors.walletBrown,
                    size: 18,
                  ),
                  const Gap(8),
                  Text(
                    'Waiting for driver pickup',
                    style: context.semiBold16.copyWith(
                      color: context.colors.walletBrown,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
          else if (order.status == SellerOrderStatus.completed)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: context.colors.vpGreen.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: context.colors.vpGreen.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    PhosphorIcons.checkCircle(),
                    color: context.colors.vpGreen,
                    size: 18,
                  ),
                  const Gap(8),
                  Text(
                    'Order Completed - Payment Released',
                    style: context.semiBold16.copyWith(
                      color: context.colors.vpGreen,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class SellerOrderItem {
  const SellerOrderItem({
    required this.title,
    required this.quantity,
    required this.price,
    this.unit = 'bundle',
    this.imageAsset,
  });

  final String title;
  final int quantity;
  final String price;
  final String unit;
  final String? imageAsset;
}
