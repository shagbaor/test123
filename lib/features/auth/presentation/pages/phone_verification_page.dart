import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_back_button.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/core/widget/otp_text_field.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';

@RoutePage()
class PhoneVerificationPage extends ConsumerStatefulWidget {
  const PhoneVerificationPage({required this.phoneNumber, super.key});

  final String phoneNumber;

  @override
  ConsumerState<PhoneVerificationPage> createState() =>
      _PhoneVerificationPageState();
}

class _PhoneVerificationPageState extends ConsumerState<PhoneVerificationPage> {
  late final TextEditingController _codeController;
  Timer? _timer;
  int _secondsRemaining = 45;
  bool _isVerified = false;

  @override
  void initState() {
    super.initState();
    _codeController = TextEditingController();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codeController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _secondsRemaining = 45;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _timer?.cancel();
        }
      });
    });
  }

  bool get _isCodeComplete => _codeController.text.length == 4;

  Future<void> _verifyCode() async {
    if (!_isCodeComplete) return;

    final success = await ref
        .read(authNotifier.notifier)
        .verifyPhoneCode(
          phoneNumber: widget.phoneNumber,
          code: _codeController.text,
        );

    if (success && mounted) {
      setState(() {
        _isVerified = true;
      });
    }
  }

  Future<void> _resendCode() async {
    if (_secondsRemaining > 0) return;

    _codeController.clear();

    final success = await ref.read(authNotifier.notifier).resendPhoneCode(
          phoneNumber: widget.phoneNumber,
        );

    if (success && mounted) {
      _startTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isVerified) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      PhosphorIcons.sealCheck(),
                      color: context.colors.vpGreenLight,
                      size: 120,
                    ),
                    Icon(
                      PhosphorIcons.check(),
                      color: context.colors.vpSecondary,
                      size: 50,
                    ),
                  ],
                ),
                const Gap(32),
                Text(
                  'Your Phone number have been verified',
                  style: context.semiBold20.copyWith(
                    color: context.colors.vpTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const Gap(8),
                Text(
                  'You will be redirected',
                  style: context.regular14.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }

    final timerText = '00:${_secondsRemaining.toString().padLeft(2, '0')}';
    final isTimerActive = _secondsRemaining > 0;
    final authState = ref.watch(authNotifier);
    final isResending = authState.isLoading;
    final isVerifying = authState.isVerifying;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Gap(20),
              Row(
                children: [
                  const AppBackButton(),
                  const Gap(16),
                  Expanded(
                    child: Text(
                      'Verify Your Phone Number',
                      style: context.medium20.copyWith(
                        color: context.colors.vpTextColor,
                      ),
                    ),
                  ),
                ],
              ),
              const Gap(32),
              Text(
                'We sent a 4-digit code to ${widget.phoneNumber}',
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
                textAlign: TextAlign.center,
              ),
              const Gap(32),
              OtpTextField(
                controller: _codeController,
                onChanged: (_) => setState(() {}),
                enabled: !isResending && !isVerifying,
              ),
              const Gap(32),
              AppButton(
                onPressed: _verifyCode,
                text: 'Verify',
                isLoading: isVerifying,
                disabled: !_isCodeComplete || isResending || isVerifying,
              ),
              if (!isTimerActive) ...[
                const Gap(24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Didn't receive it? ",
                      style: context.regular14.copyWith(
                        color: context.colors.vpMuteText,
                      ),
                    ),
                    if (isResending)
                      SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            context.colors.vpGreen,
                          ),
                        ),
                      )
                    else
                      GestureDetector(
                        onTap: (isTimerActive || isVerifying)
                            ? null
                            : _resendCode,
                        child: Text(
                          'Resend code',
                          style: context.semiBold16.copyWith(
                            fontSize: 14,
                            color: (isTimerActive || isVerifying)
                                ? context.colors.vpMuteText
                                : context.colors.vpGreen,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
              if (isTimerActive) ...[
                const Gap(8),
                Text(
                  'Resend available in $timerText',
                  style: context.regular12.copyWith(
                    color: context.colors.vpMuteText,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
