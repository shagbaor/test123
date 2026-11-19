import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/extension/currency_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_notification.dart';
import 'package:vorapicks/features/wallet/presentation/providers/saved_payment_methods_notifier.dart';
import 'package:vorapicks/features/wallet/presentation/widgets/saved_payment_card.dart';

@RoutePage()
class SavedPaymentMethodsPage extends ConsumerWidget {
  const SavedPaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(savedPaymentMethodsProvider);
    final notifier = ref.read(savedPaymentMethodsProvider.notifier);
    return Scaffold(
      body: Column(
        children: [
          const Gap(55),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
            child: Row(
              children: [
                const AppBackButton(),
                const Gap(16),
                Text(
                  'Saved Payment Method',
                  style: context.semiBold20,
                ),
              ],
            ),
          ),
          // Scrollable Content
          Expanded(
            child: state.isLoading && state.methods.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    children: [
                      for (final item in state.methods)
                        SavedPaymentCard(
                          methodId: item.id,
                        ),
                      GestureDetector(
                        onTap: () => context.router.push(const AddMoneyRoute()),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: context.colors.vpLightGrey,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: context.colors.vpStroke),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: context.colors.vpStroke,
                                  ),
                                ),
                                child: Icon(
                                  PhosphorIcons.wallet(),
                                  color: context.colors.vpGreen,
                                  size: 20,
                                ),
                              ),
                              const Gap(12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Vorapicks Wallet',
                                      style: context.semiBold16.copyWith(
                                        fontSize: 15,
                                      ),
                                    ),
                                    const Gap(2),
                                    Text(
                                      'Balance: ${24.50.naira} · Tap to top up',
                                      style: context.regular12.copyWith(
                                        color: context.colors.vpMuteText,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                PhosphorIcons.caretRight(),
                                color: context.colors.vpMuteText,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Gap(24),
                      // Add Card Button
                      GestureDetector(
                        onTap: () {
                          notifier.addCard();
                          AppNotification.success(
                            'New card added successfully',
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                PhosphorIcons.plus(),
                                color: context.colors.vpGreen,
                                size: 16,
                              ),
                              const Gap(6),
                              Text(
                                'Add Card',
                                style: context.semiBold16.copyWith(
                                  color: context.colors.vpGreen,
                                ),
                              ),
                            ],
                          ),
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
