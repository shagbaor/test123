import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';

@RoutePage()
class RequestSubmittedPage extends StatelessWidget {
  const RequestSubmittedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.vpWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              const Spacer(),
              // Scalloped Badge checkmark
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      PhosphorIcons.sealCheck(PhosphorIconsStyle.fill),
                      color: context.colors.vpGreenLight,
                      size: 140,
                    ),
                    Icon(
                      PhosphorIcons.check(PhosphorIconsStyle.bold),
                      color: context.colors.vpGreen,
                      size: 54,
                    ),
                  ],
                ),
              ),
              const Gap(32),
              // Success Title
              Text(
                'Request Submitted!',
                style: context.semiBold24.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.colors.vpTextColor,
                ),
              ),
              const Gap(12),
              // Success Message
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Your shopping request has been sent to our sellers. You'll get a notification once a seller sends you suggestions.",
                  textAlign: TextAlign.center,
                  style: context.regular14.copyWith(
                    color: context.colors.vpMuteText,
                    height: 1.5,
                  ),
                ),
              ),
              const Spacer(),
              // Go Home action
              AppButton(
                text: 'Go Home',
                onPressed: () {
                  context.router.replaceAll([const HomeShellRoute()]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
