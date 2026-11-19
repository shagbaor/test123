import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/features/auth/presentation/providers/rider_registration_notifier.dart';

class RiderStepHeader extends ConsumerWidget {
  const RiderStepHeader({
    super.key,
    this.onBack,
  });

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(riderRegistrationProvider);
    final notifier = ref.read(riderRegistrationProvider.notifier);
    final currentStep = state.currentStep;

    final (title, subtitle) = switch (currentStep) {
      1 => (
          'Your personal details',
          'We need this to verify your identity.',
        ),
      2 || 3 => (
          'Upload your credentials',
          'These are required for all dispatch riders.',
        ),
      _ => (
          'Review your application',
          'Ensure all details are correct before submission.',
        ),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Step $currentStep of 4',
              style: context.regular12.copyWith(
                color: context.colors.vpMuteText,
              ),
            ),
            Row(
              children: List.generate(4, (index) {
                final isCurrent = index + 1 == currentStep;
                return Container(
                  margin: const EdgeInsets.only(left: 4),
                  width: isCurrent ? 24 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? context.colors.vpGreen
                        : context.colors.vpGray100,
                    borderRadius: BorderRadius.circular(3),
                  ),
                );
              }),
            ),
          ],
        ),
        const Gap(16),
        InkWell(
          onTap: onBack ?? () {
            if (currentStep > 1) {
              notifier.previousStep();
            } else {
              Navigator.of(context).maybePop();
            }
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: context.colors.vpInputBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              PhosphorIcons.arrowLeft(),
              size: 20,
              color: context.colors.vpTextColor,
            ),
          ),
        ),
        const Gap(20),
        Text(
          title,
          style: context.semiBold24.copyWith(
            color: context.colors.vpTextColor,
          ),
        ),
        const Gap(4),
        Text(
          subtitle,
          style: context.regular14.copyWith(
            color: context.colors.vpMuteText,
          ),
        ),
      ],
    );
  }
}
