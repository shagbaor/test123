import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';

@RoutePage()
class EmailVerificationPage extends ConsumerWidget {
  const EmailVerificationPage({required this.email, super.key});

  final String email;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authNotifier);
    return Scaffold(
      appBar: AppBar(title: const Text('Verify email')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: context.colors.vpWhite,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: context.colors.vpStroke),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Pending verification', style: context.medium18),
                    const Gap(10),
                    Text(
                      'We are waiting for confirmation from $email.',
                      style: context.regular12.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Gap(24),
                    AppButton(
                      onPressed: authState.isVerifying
                          ? null
                          : ref.read(authNotifier.notifier).verifyDemoEmail,
                      isLoading: authState.isVerifying,
                      text: 'Mark verification complete',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
