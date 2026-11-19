import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/auth/models/user_role.dart';
import 'package:vorapicks/features/auth/presentation/providers/current_role_provider.dart';
import 'package:vorapicks/features/messages/models/chat_session.dart';
import 'package:vorapicks/features/messages/presentation/providers/messages_notifier.dart';
import 'package:vorapicks/features/orders/models/user_order.dart';
import 'package:vorapicks/features/orders/presentation/providers/orders_notifier.dart';
import 'package:vorapicks/features/orders/presentation/sheets/personal_shopping_request_sheet.dart';
import 'package:vorapicks/features/orders/presentation/widgets/seller_orders_content.dart';
import 'package:vorapicks/features/orders/presentation/widgets/user_order_card.dart';

@RoutePage()
class OrderPage extends ConsumerStatefulWidget {
  const OrderPage({super.key});

  @override
  ConsumerState<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends ConsumerState<OrderPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(ordersProvider.notifier).loadOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    final role = ref.watch(currentRoleProvider);

    if (role == UserRole.seller) {
      return const SellerOrdersContent();
    }

    final state = ref.watch(ordersProvider);
    final messagesNotifier = ref.read(messagesProvider.notifier);

    Future<void> openOrderChat(UserOrder order) async {
      final participantId = order.participantId;
      final participantName = order.participantName;
      if (participantId == null || participantName == null) {
        AppNotification.error('This order has no messaging participant yet.');
        return;
      }

      final session = await messagesNotifier.ensureChatSession(
        participantId: participantId,
        name: participantName,
        partnerRole: PartnerRole.seller,
        avatarUrl: order.participantAvatar ?? '',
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

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(55),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'My Orders',
                  style: context.semiBold20.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                ),
                Text(
                  'Track and manage your purchases',
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: state.isLoading && state.orders.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [
                      ...state.orders.map(
                        (order) => OrderCard(
                          order: order,
                          onTrackTap: () => context.router.push(
                            TrackOrderRoute(orderid: order.orderId),
                          ),
                          onMessageTap: () => openOrderChat(order),
                        ),
                      ),
                      const Gap(8),
                      // Personal Shopping Promo Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: context.colors.walletOrangeBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: context.colors.walletOrange.withValues(
                              alpha: 0.15,
                            ),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: context.colors.walletOrange
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    PhosphorIcons.user(PhosphorIconsStyle.fill),
                                    color: context.colors.walletOrange,
                                    size: 20,
                                  ),
                                ),
                                const Gap(12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Personal Shopping',
                                        style: context.semiBold16.copyWith(
                                          fontSize: 15,
                                          color: context.colors.vpTextColor,
                                        ),
                                      ),
                                      const Gap(2),
                                      Text(
                                        "Can't find what you need? Let us shop for you.",
                                        style: context.regular12.copyWith(
                                          color: context.colors.vpMuteText,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const Gap(16),
                            AppButton(
                              text: 'Make a Shopping Request',
                              backgroundColor: context.colors.walletOrange,
                              onPressed: () {
                                context.showBottomSheet(
                                  child: const PersonalShoppingRequestSheet(),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const Gap(24),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
