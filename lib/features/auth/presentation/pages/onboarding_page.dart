import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';
import 'package:vorapicks/core/widget/app_button.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/features/auth/presentation/providers/onboarding_notifier.dart';
import 'package:vorapicks/gen/assets.gen.dart';

@RoutePage()
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    ref.read(onboardingNotifier.notifier).setPage(page);
  }

  void _skipToEnd() {
    _pageController.animateToPage(
      _slides.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  List<_OnboardingSlideData> get _slides => [
    _OnboardingSlideData(
      asset: Assets.images.onboard1,
      title: 'Order from your\nfavorite restaurants',
      subtitle: 'Browse menus, place orders, and track deliveries in real time.',
    ),
    _OnboardingSlideData(
      asset: Assets.images.onboard3,
      title: 'Fast delivery\nto your door',
      subtitle: 'Get your food delivered hot and fresh, wherever you are.',
    ),
    _OnboardingSlideData(
      asset: Assets.images.onboard2,
      title: 'Easy payments',
      subtitle: 'Pay securely with your preferred payment method.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifier);
    final onboardingState = ref.watch(onboardingNotifier);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Gap(60),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: GestureDetector(
                onTap: _skipToEnd,
                child: Text(
                  'Skip',
                  style: context.regular12.copyWith(
                    color: context.colors.vpTextColor,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
          const Gap(8),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              physics: const ClampingScrollPhysics(),
              itemCount: _slides.length,
              itemBuilder: (_, index) {
                final slide = _slides[index];
                return _OnboardingSlide(
                  asset: slide.asset,
                  title: slide.title,
                  subtitle: slide.subtitle,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _slides.length,
                    (index) => _PageDot(
                      isActive: index == onboardingState.currentPage,
                    ),
                  ),
                ),
                const Gap(32),
                AppButton(
                  onPressed: authState.isLoading
                      ? null
                      : () => context.router.push(const SignInRoute()),
                  backgroundColor: context.colors.vpLightGrey,
                  foregroundColor: context.colors.vpTextColor,
                  icon: Assets.images.google.image(width: 16, height: 16),
                  text: 'Continue with Google',
                ),
                const Gap(12),
                AppButton(
                  onPressed: authState.isLoading
                      ? null
                      : () => context.router.push(const SignInRoute()),
                  backgroundColor: context.colors.vpLightGrey,
                  foregroundColor: context.colors.vpTextColor,
                  icon: Icon(
                    PhosphorIcons.appleLogo(),
                    size: 22,
                    color: Colors.black,
                  ),
                  text: 'Continue with Apple',
                ),
                const Gap(16),
                GestureDetector(
                  onTap: () => context.router.push(const RoleSelectionRoute()),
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
          const Gap(24),
        ],
      ),
    );
  }
}

class _OnboardingSlideData {
  const _OnboardingSlideData({
    required this.asset,
    required this.title,
    required this.subtitle,
  });

  final AssetGenImage asset;
  final String title;
  final String subtitle;
}

class _OnboardingSlide extends StatelessWidget {
  const _OnboardingSlide({
    required this.asset,
    required this.title,
    required this.subtitle,
  });

  final AssetGenImage asset;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F8E8),
                borderRadius: BorderRadius.circular(24),
              ),
              clipBehavior: Clip.antiAlias,
              child: asset.image(
                fit: BoxFit.fitHeight,
              ),
            ),
          ),
          const Gap(28),
          Text(
            title,
            style: context.semiBold24.copyWith(
              color: context.colors.vpTextColor,
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
          const Gap(12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              subtitle,
              style: context.regular12.copyWith(
                color: context.colors.vpMuteText,
                fontSize: 15,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const Gap(24),
        ],
      ),
    );
  }
}

class _PageDot extends StatelessWidget {
  const _PageDot({required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 1),
      width: isActive ? 20 : 7,
      height: 7,
      decoration: BoxDecoration(
        color: isActive ? context.colors.vpSecondary : context.colors.vpStroke,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
