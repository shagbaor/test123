import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_icon_button.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';
import 'package:vorapicks/features/orders/models/order_step.dart';
import 'package:vorapicks/features/orders/presentation/providers/track_order_notifier.dart';
import 'package:vorapicks/features/orders/presentation/widgets/order_status_step_tile.dart';
import 'package:vorapicks/features/orders/presentation/widgets/rider_delivery_step_tile.dart';
import 'package:vorapicks/gen/assets.gen.dart';

@RoutePage()
class TrackOrderPage extends ConsumerWidget {
  const TrackOrderPage({
    @PathParam('orderid') required this.orderid,
    super.key,
  });

  final String orderid;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(currentRoleProvider);
    final isRider = role == UserRole.rider;

    final state = ref.watch(trackOrderProvider(orderid));
    final notifier = ref.read(trackOrderProvider(orderid).notifier);

    final displayOrder = state.order;

    if (!isRider && state.isLoading && displayOrder == null) {
      return Scaffold(
        backgroundColor: context.colors.vpWhite,
        body: Center(
          child: CircularProgressIndicator(color: context.colors.vpGreen),
        ),
      );
    }

    if (!isRider && state.error != null && displayOrder == null) {
      return Scaffold(
        backgroundColor: context.colors.vpWhite,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  state.error!,
                  style: context.regular14.copyWith(
                    color: context.colors.vpRed,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(16),
                AppButton(
                  onPressed: notifier.loadOrderDetails,
                  text: 'Retry',
                ),
              ],
            ),
          ),
        ),
      );
    }

    final buyerSteps = [
      const OrderStep(
        title: 'Order Placed',
        subtitle: 'Your order has been received',
        time: '09:15 AM',
        stepIndex: 1,
      ),
      const OrderStep(
        title: 'Order Confirmed',
        subtitle: 'Seller confirmed your order',
        time: '09:18 AM',
        stepIndex: 2,
      ),
      const OrderStep(
        title: 'Being Prepared',
        subtitle: 'Seller is preparing your items',
        time: '09:25 AM',
        stepIndex: 3,
      ),
      const OrderStep(
        title: 'Ready for Pickup',
        subtitle: 'Order packed and ready',
        time: '09:55 AM',
        stepIndex: 4,
      ),
      OrderStep(
        title: 'Out for Delivery',
        subtitle: 'Dispatch rider is on the way',
        time: '10:10 AM',
        stepIndex: 5,
        showConfirmButton: displayOrder?.status.toLowerCase() ==
                'out for delivery' &&
            !state.isDeliveryConfirmed,
      ),
      OrderStep(
        title: 'Delivered',
        subtitle: 'Order delivered successfully',
        time: state.isDeliveryConfirmed ? '10:25 AM' : '--',
        stepIndex: 6,
        icon: PhosphorIcons.houseLine(),
      ),
    ];

    const riderSteps = [
      (
        title: 'Heading to Pickup',
        subtitle: null,
        status: RiderStepStatus.completed
      ),
      (
        title: 'Heading to Pickup',
        subtitle: null,
        status: RiderStepStatus.completed
      ),
      (
        title: 'Arrived at Seller',
        subtitle: null,
        status: RiderStepStatus.completed
      ),
      (
        title: 'Items Picked Up',
        subtitle: null,
        status: RiderStepStatus.completed
      ),
      (
        title: 'Delivering',
        subtitle: 'En route to buyer',
        status: RiderStepStatus.active
      ),
      (
        title: 'Delivered',
        subtitle: null,
        status: RiderStepStatus.upcoming
      ),
    ];

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: Stack(
        children: [
          // Map Background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.sizeOf(context).height * 0.45,
            child: Image.asset(
              Assets.images.minimalMapBackground.path,
              fit: BoxFit.cover,
            ),
          ),

          // Header Overlay
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppIconButton(
                      icon: PhosphorIcons.arrowLeft(),
                      isCircle: true,
                      onTap: () => context.router.maybePop(),
                      backgroundColor: context.colors.vpWhite,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF28A37B),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        isRider ? '1.2 km to pickup' : orderid,
                        style: context.semiBold16.copyWith(
                          color: context.colors.vpWhite,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
            ),
          ),

          // Sliding Status Sheet
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: MediaQuery.sizeOf(context).height * 0.58,
            child: Container(
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      isRider ? 'Delivery Progress' : 'Order Status',
                      style: context.semiBold20.copyWith(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const Gap(16),
                  Expanded(
                    child: isRider
                        ? ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            itemCount: riderSteps.length,
                            itemBuilder: (context, index) {
                              final step = riderSteps[index];
                              return RiderDeliveryStepTile(
                                title: step.title,
                                subtitle: step.subtitle,
                                status: step.status,
                                isLast: index == riderSteps.length - 1,
                              );
                            },
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            itemCount: buyerSteps.length,
                            itemBuilder: (context, index) {
                              return OrderStatusStepTile(
                                orderId: orderid,
                                step: buyerSteps[index],
                                isLast: index == buyerSteps.length - 1,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
