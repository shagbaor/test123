import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/core/widget/app_text_field.dart';
import 'package:vorapicks/core/widget/unfocus_wrapper.dart';
import 'package:vorapicks/features/checkout/models/checkout_state.dart';
import 'package:vorapicks/features/checkout/models/delivery_details.dart';
import 'package:vorapicks/features/checkout/presentation/providers/checkout_notifier.dart';

@RoutePage()
class DeliveryDetailsPage extends ConsumerStatefulWidget {
  const DeliveryDetailsPage({super.key});

  @override
  ConsumerState<DeliveryDetailsPage> createState() =>
      _DeliveryDetailsPageState();
}

class _DeliveryDetailsPageState extends ConsumerState<DeliveryDetailsPage> {
  late final TextEditingController _addressController;
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    final state = ref.read(checkoutProvider);
    _addressController = TextEditingController(
      text: state.deliveryDetails?.address ?? '',
    );
    _noteController = TextEditingController(
      text: state.deliveryDetails?.deliveryNote ?? '',
    );
  }

  @override
  void dispose() {
    _addressController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(checkoutProvider);
    final notifier = ref.read(checkoutProvider.notifier);

    // Sync controllers if state changes externally
    ref.listen<CheckoutState>(checkoutProvider, (prev, next) {
      if (prev?.deliveryDetails?.address != next.deliveryDetails?.address &&
          next.deliveryDetails?.address != _addressController.text) {
        _addressController.text = next.deliveryDetails?.address ?? '';
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text('Delivery Details', style: context.semiBold20),
        elevation: 0,
        backgroundColor: context.colors.vpWhite,
      ),
      body: UnfocusWrapper(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Delivery Address
              Text('Delivery Address', style: context.medium16),
              const Gap(8),
              AppTextField(
                controller: _addressController,
                hint: 'Enter delivery address',
                onChanged: notifier.updateAddress,
              ),
              const Gap(8),
              GestureDetector(
                onTap: () =>
                    AppNotification.info('Location services coming soon'),
                child: Text(
                  'Use current location',
                  style: context.regular14.copyWith(
                    color: context.colors.vpSecondary,
                  ),
                ),
              ),

              const Gap(24),

              // Delivery Time
              Text('Delivery Time', style: context.medium16),
              const Gap(12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: DeliveryTimeSlot.values.map((slot) {
                  final isSelected =
                      state.deliveryDetails?.deliveryTimeSlot == slot;
                  return ChoiceChip(
                    label: Text(slot.label),
                    selected: isSelected,
                    onSelected: (_) => notifier.selectTimeSlot(slot),
                    selectedColor: context.colors.vpGreen,
                    labelStyle:
                        (isSelected ? context.regular14 : context.regular14)
                            .copyWith(
                              color: isSelected
                                  ? context.colors.vpWhite
                                  : context.colors.vpTextColor,
                            ),
                    side: BorderSide(
                      color: isSelected
                          ? context.colors.vpGreen
                          : context.colors.vpStroke,
                    ),
                    backgroundColor: context.colors.vpWhite,
                  );
                }).toList(),
              ),

              const Gap(24),

              // Delivery Note
              Text('Delivery Note (Optional)', style: context.medium16),
              const Gap(8),
              AppTextField(
                controller: _noteController,
                maxLines: 3,
                hint: 'Gate code, landmark, instructions for driver...',
                onChanged: notifier.updateNote,
              ),
              const Gap(4),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${_noteController.text.length}/200',
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                ),
              ),

              const Gap(24),

              // Escrow info card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.vpLightGrey,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(PhosphorIcons.shield(), color: context.colors.vpGreen),
                    const Gap(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Escrow Payment Active',
                            style: context.semiBold16,
                          ),
                          const Gap(2),
                          Text(
                            'Your payment is held until delivery confirmed',
                            style: context.regular12.copyWith(
                              color: context.colors.vpMuteText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                if (notifier.validateDeliveryDetails()) {
                  notifier.loadPaymentMethods();
                  context.router.push(const PaymentMethodRoute());
                } else {
                  AppNotification.error('Please enter a delivery address');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.vpGreen,
                foregroundColor: context.colors.vpWhite,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'Continue to payment',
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
