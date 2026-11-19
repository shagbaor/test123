import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/checkout/models/checkout_state.dart';
import 'package:vorapicks/features/checkout/presentation/providers/checkout_notifier.dart';

@RoutePage()
class PaymentSuccessPage extends ConsumerStatefulWidget {
  const PaymentSuccessPage({super.key});

  @override
  ConsumerState<PaymentSuccessPage> createState() => _PaymentSuccessPageState();
}

class _PaymentSuccessPageState extends ConsumerState<PaymentSuccessPage> {
  @override
  void initState() {
    super.initState();
    ref.read(checkoutProvider.notifier).markPlaced();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<CheckoutStep>(
      checkoutProvider.select((s) => s.step),
      (prev, next) {
        if (next == CheckoutStep.placed) {
          final orderId = ref.read(checkoutProvider).orderId ?? '';
          context.router.replaceAll([OrdersRoute(orderId: orderId)]);
        }
      },
    );

    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: context.colors.vpGreenLight,
                shape: BoxShape.circle,
              ),
              child: Icon(
                PhosphorIcons.checkCircle(),
                color: context.colors.vpGreen,
                size: 48,
              ),
            ),
            const Gap(24),
            Text(
              'Payment Successful',
              style: context.semiBold24.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: context.colors.vpTextColor,
              ),
            ),
            const Gap(8),
            Text(
              'Redirecting to your order...',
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
