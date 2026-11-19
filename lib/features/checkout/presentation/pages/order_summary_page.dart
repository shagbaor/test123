import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/cost_row.dart';
import 'package:vorapicks/features/checkout/models/checkout_state.dart';
import 'package:vorapicks/features/checkout/presentation/providers/checkout_notifier.dart';

@RoutePage()
class OrderSummaryPage extends ConsumerWidget {
  const OrderSummaryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(checkoutProvider);
    final notifier = ref.read(checkoutProvider.notifier);
    final summary = state.orderSummary;

    ref.listen<CheckoutState>(checkoutProvider, (prev, next) {
      if (prev?.step == CheckoutStep.orderSummary &&
          next.step == CheckoutStep.bankTransfer) {
        context.router.push(const BankTransferRoute());
      } else if (prev?.step == CheckoutStep.orderSummary &&
          next.step == CheckoutStep.processing) {
        context.router.push(const PaymentProcessingRoute());
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text('Order Summary', style: context.semiBold20),
        elevation: 0,
        backgroundColor: context.colors.vpWhite,
      ),
      body: state.isLoading
          ? const Center(child: CircularProgressIndicator())
          : summary == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Text(
                  'No order data. Please go back and try again.',
                  style: context.regular14.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Item list
                  ...summary.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: context.colors.vpLightGrey,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                item.productImage,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Icon(
                                  PhosphorIcons.image(),
                                  color: context.colors.vpMuteText,
                                ),
                              ),
                            ),
                          ),
                          const Gap(12),
                          Expanded(
                            child: Text(
                              item.productName,
                              style: context.regular14,
                            ),
                          ),
                          Text(
                            item.price.formatted,
                            style: context.semiBold16,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Gap(20),

                  // Delivery address
                  Row(
                    children: [
                      Icon(
                        PhosphorIcons.mapPin(),
                        color: context.colors.vpMuteText,
                        size: 20,
                      ),
                      const Gap(8),
                      Expanded(
                        child: Text(
                          summary.deliveryAddress,
                          style: context.regular14,
                        ),
                      ),
                    ],
                  ),

                  const Gap(12),

                  // Payment method
                  Row(
                    children: [
                      Icon(
                        PhosphorIcons.bank(),
                        color: context.colors.vpMuteText,
                        size: 20,
                      ),
                      const Gap(8),
                      Text(
                        summary.paymentMethodLabel,
                        style: context.regular14,
                      ),
                    ],
                  ),

                  const Gap(12),

                  // Payment protection
                  Row(
                    children: [
                      Icon(
                        PhosphorIcons.checkCircle(),
                        color: context.colors.vpGreen,
                        size: 20,
                      ),
                      const Gap(8),
                      Text(
                        'Payment protection active',
                        style: context.regular14,
                      ),
                    ],
                  ),

                  const Gap(20),

                  // Cost breakdown
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.colors.vpLightGrey,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        CostRow(
                          label: 'Subtotal',
                          value: summary.subtotal.formatted,
                        ),
                        const Gap(8),
                        CostRow(
                          label: 'Delivery Fee',
                          value: summary.deliveryFee.formatted,
                        ),
                        const Gap(8),
                        CostRow(
                          label: 'Service Fee',
                          value: summary.serviceFee.formatted,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Divider(
                            color: context.colors.vpDivider,
                            height: 1,
                          ),
                        ),
                        CostRow(
                          label: 'Total',
                          value: summary.total.formatted,
                          valueColor: context.colors.vpGreen,
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: state.isPlacingOrder ? null : notifier.placeOrder,
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.vpGreen,
                foregroundColor: context.colors.vpWhite,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: state.isPlacingOrder
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: context.colors.vpWhite,
                      ),
                    )
                  : Text(
                      'Place Order & Pay',
                      style: context.semiBold16.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: context.colors.vpWhite,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
