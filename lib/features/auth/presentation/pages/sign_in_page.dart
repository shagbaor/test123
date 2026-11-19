import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/widgets/brand_header.dart';
import 'package:vorapicks/features/auth/presentation/widgets/divider_with_text.dart';
import 'package:vorapicks/features/auth/presentation/widgets/phone_input_field.dart';
import 'package:vorapicks/gen/assets.gen.dart';

@RoutePage()
class SignInPage extends ConsumerStatefulWidget {
  const SignInPage({super.key});

  @override
  ConsumerState<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends ConsumerState<SignInPage> {
  late final TextEditingController _phoneController;
  String _countryCode = '+234';

  @override
  void initState() {
    super.initState();
    _phoneController = TextEditingController();
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifier);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Gap(80),
              const BrandHeader(),
              const Gap(80),
              Text(
                'Welcome Back!',
                style: context.semiBold32.copyWith(
                  color: context.colors.vpTextColor,
                ),
              ),
              const Gap(8),
              Text(
                'Join thousands buying fresh daily',
                style: context.regular14.copyWith(
                  color: context.colors.vpMuteText,
                ),
              ),
              const Gap(32),
              PhoneInputField(
                controller: _phoneController,
                countryCode: _countryCode,
                onCountryChanged: (code) {
                  setState(() => _countryCode = code);
                },
              ),
              const Gap(16),
              AppButton(
                onPressed: () {
                  final phone = _phoneController.text.trim();
                  if (phone.isNotEmpty) {
                    final fullPhone = '$_countryCode $phone';
                    context.pushRoute(PhoneVerificationRoute(phoneNumber: fullPhone));
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter a phone number')),
                    );
                  }
                },
                backgroundColor: context.colors.vpGreen,
                foregroundColor: context.colors.vpWhite,
                text: 'Continue with SMS',
                isLoading: authState.isLoading,
              ),
              const Gap(24),
              const DividerWithText(text: 'or with'),
              const Gap(24),
              AppButton(
                onPressed: () {},
                backgroundColor: context.colors.vpLightGrey,
                foregroundColor: context.colors.vpTextColor,
                icon: Assets.images.google.image(width: 16, height: 16),
                text: 'Continue with Google',
              ),
              const Gap(12),
              AppButton(
                onPressed: () {},
                backgroundColor: context.colors.vpLightGrey,
                foregroundColor: context.colors.vpTextColor,
                icon: Icon(
                  PhosphorIcons.appleLogo(),
                  size: 22,
                  color: Colors.black,
                ),
                text: 'Continue with Apple',
              ),
              const Gap(24),
              GestureDetector(
                onTap: () => context.pushRoute(const RoleSelectionRoute()),
                child: RichText(
                  text: TextSpan(
                    text: "Don't have an account? ",
                    style: context.regular14.copyWith(
                      color: context.colors.vpMuteText,
                    ),
                    children: [
                      TextSpan(
                        text: 'Create account',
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
      ),
    );
  }
}
