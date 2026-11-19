import 'package:auto_route/auto_route.dart';
import 'package:custom_rating_bar/custom_rating_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/orders/presentation/providers/delivery_confirmed_notifier.dart';

@RoutePage()
class DeliveryConfirmedPage extends ConsumerWidget {
  const DeliveryConfirmedPage({
    @PathParam('orderid') required this.orderid,
    @PathParam('price') required this.price,
    super.key,
  });

  final String orderid;
  final double price;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(deliveryConfirmedProvider(orderid));
    final notifier = ref.read(deliveryConfirmedProvider(orderid).notifier);

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              const Gap(40),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: context.colors.vpGreenLight.withValues(alpha: 0.5),
                ),
                alignment: Alignment.center,
                child: Icon(
                  PhosphorIcons.sealCheck(PhosphorIconsStyle.fill),
                  color: context.colors.vpGreen,
                  size: 80,
                ),
              ),
              const Gap(24),
              Text(
                'Delivery Confirmed!',
                style: context.semiBold24.copyWith(
                  color: context.colors.vpTextColor,
                ),
              ),
              const Gap(12),
              Text(
                'Your payment of \$${price.toStringAsFixed(2)} has been released to the seller.',
                textAlign: TextAlign.center,
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                  height: 1.5,
                ),
              ),
              const Gap(40),
              Text(
                'Rate your experience',
                style: context.semiBold16.copyWith(
                  fontSize: 15,
                  color: context.colors.vpTextColor,
                ),
              ),
              const Gap(16),
              RatingBar(
                filledIcon: PhosphorIcons.star(PhosphorIconsStyle.fill),
                emptyIcon: PhosphorIcons.star(),
                emptyColor: context.colors.walletOrange,
                filledColor: context.colors.walletOrange,
                initialRating: state.rating.toDouble(),
                onRatingChanged: (value) => notifier.updateRating(value.toInt()),
                size: 36,
              ),
              const Gap(32),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: context.colors.vpStroke),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  maxLines: 4,
                  onChanged: notifier.updateReviewText,
                  decoration: const InputDecoration(
                    hintText: 'Tell us about your experience...',
                    border: InputBorder.none,
                  ),
                  style: context.regular14.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
              ),
              const Gap(40),
              AppButton(
                text: 'Submit Review',
                isLoading: state.isSubmittingReview,
                onPressed: state.rating > 0
                    ? () async {
                        final success = await notifier.submitReview();
                        if (success && context.mounted) {
                          AppNotification.success('Thank you for your feedback!');
                          context.router.maybePop();
                        }
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
