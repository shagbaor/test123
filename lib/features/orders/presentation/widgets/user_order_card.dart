import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/features/orders/models/user_order.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    required this.order,
    this.onTrackTap,
    this.onMessageTap,
    super.key,
  });

  final UserOrder order;
  final VoidCallback? onTrackTap;
  final VoidCallback? onMessageTap;

  @override
  Widget build(BuildContext context) {
    final isDelivered = order.status.toLowerCase() == 'delivered';
    final badgeBg = isDelivered
        ? context.colors.vpLightGrey
        : context.colors.walletMintBg;
    final badgeText = isDelivered
        ? context.colors.vpIconColor
        : context.colors.walletTeal;

    final footerIcon = order.isPaymentSecured
        ? PhosphorIcons.shield(PhosphorIconsStyle.fill)
        : PhosphorIcons.checkCircle(PhosphorIconsStyle.fill);
    final footerColor = order.isPaymentSecured
        ? context.colors.walletOrange
        : context.colors.vpGreen;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.vpWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.colors.vpStroke,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.orderId,
                style: context.semiBold16.copyWith(
                  color: context.colors.vpTextColor,
                  fontSize: 16,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: badgeBg,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  order.status,
                  style: context.regular12.copyWith(
                    color: badgeText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Gap(4),
          // Subtitle
          Text(
            '${order.date} · ${order.itemCount} items',
            style: context.regular12.copyWith(
              color: context.colors.vpMuteText,
            ),
          ),
          const Gap(12),

          // Progress Segments
          Row(
            children: List.generate(order.totalSteps, (index) {
              final isActive = index < order.statusStep;
              return Expanded(
                child: Container(
                  height: 5,
                  margin: EdgeInsets.only(
                    right: index == order.totalSteps - 1 ? 0 : 4,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? context.colors.vpPrimary
                        : context.colors.vpDivider,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const Gap(6),
          // Progress Step Text
          Text(
            'Step ${order.statusStep} of ${order.totalSteps} · ${order.status}',
            style: context.regular12.copyWith(
              color: context.colors.vpMuteText,
              fontSize: 11,
            ),
          ),
          const Gap(16),

          // Product Images and Price
          Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: order.productImages.map((imgPath) {
                      return Container(
                        margin: const EdgeInsets.only(right: 8),
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: context.colors.vpStroke,
                            width: 0.8,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            imgPath,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const Gap(12),
              Text(
                order.price.naira,
                style: context.semiBold16.copyWith(
                  color: context.colors.vpTextColor,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const Gap(14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    footerIcon,
                    color: footerColor,
                    size: 16,
                  ),
                  const Gap(6),
                  Text(
                    order.paymentStatus,
                    style: context.regular12.copyWith(
                      color: footerColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  if (order.isAccepted) ...[
                    GestureDetector(
                      onTap: onMessageTap,
                      child: Row(
                        children: [
                          Icon(
                            PhosphorIcons.chatCircle(),
                            color: context.colors.vpSecondary,
                            size: 14,
                          ),
                          const Gap(4),
                          Text(
                            'Message',
                            style: context.regular12.copyWith(
                              color: context.colors.vpSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Gap(16),
                  ],
                  GestureDetector(
                    onTap: onTrackTap,
                    child: Row(
                      children: [
                        Text(
                          'Track Order',
                          style: context.regular12.copyWith(
                            color: context.colors.vpSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const Gap(2),
                        Icon(
                          PhosphorIcons.caretRight(),
                          color: context.colors.vpSecondary,
                          size: 14,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
