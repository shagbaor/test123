import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class CartEmptyState extends StatelessWidget {
  const CartEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Temporary placeholder image from Assets
            Assets.images.logo.svg(
              width: 120,
              height: 120,
            ),
            const Gap(32),
            Text(
              'Your cart is empty',
              style: context.semiBold24.copyWith(
                color: context.colors.vpTextColor,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Looks like you haven't added anything yet. "
                'Explore our fresh produce and delicious meals.',
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const Gap(24),
            AppButton(
              width: 180,
              height: 48,
              borderRadius: BorderRadius.circular(24),
              backgroundColor: context.colors.vpGreen,
              text: 'Start Shopping',
              onPressed: () {
                context.router.replaceAll([const HomeShellRoute()]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
