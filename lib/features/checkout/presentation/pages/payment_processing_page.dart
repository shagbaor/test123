import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/checkout/models/checkout_state.dart';
import 'package:vorapicks/features/checkout/presentation/providers/checkout_notifier.dart';

@RoutePage()
class PaymentProcessingPage extends ConsumerStatefulWidget {
  const PaymentProcessingPage({super.key});

  @override
  ConsumerState<PaymentProcessingPage> createState() =>
      _PaymentProcessingPageState();
}

class _PaymentProcessingPageState extends ConsumerState<PaymentProcessingPage> {
  @override
  void initState() {
    super.initState();
    ref.read(checkoutProvider.notifier).startPolling();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<CheckoutState>(checkoutProvider, (prev, next) {
      if (prev?.step == CheckoutStep.processing &&
          next.step == CheckoutStep.success) {
        context.router.push(const PaymentSuccessRoute());
      }
    });

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      appBar: AppBar(
        leading: const BackButton(color: Colors.black),
        title: Text(
          'Bank Transfer',
          style: context.semiBold20.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: context.colors.vpTextColor,
          ),
        ),
        backgroundColor: context.colors.vpWhite,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF3E0),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      context.colors.iconOrange,
                    ),
                  ),
                ),
              ),
            ),
            const Gap(24),
            Text(
              'Processing Payment',
              style: context.semiBold24.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: context.colors.vpTextColor,
              ),
            ),
            const Gap(8),
            Text(
              'Kindly hold on while we process your deposit',
              style: context.regular14.copyWith(
                fontSize: 14,
                color: context.colors.vpMuteText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
