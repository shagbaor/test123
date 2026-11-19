import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:vorapicks/app/config/app_config.dart';
import 'package:vorapicks/app/injection.dart';
import 'package:vorapicks/app/router.dart';
import 'package:vorapicks/core/base/auth_observer.dart';
import 'package:vorapicks/core/extension/context.extensions.dart';
import 'package:vorapicks/core/theme/app_theme.dart';
import 'package:vorapicks/core/theme/app_typography.dart';
import 'package:vorapicks/core/widget/unfocus_wrapper.dart';
import 'package:vorapicks/features/auth/presentation/providers/auth_notifier.dart';
import 'package:vorapicks/gen/assets.gen.dart';

class SamdevTemplateApp extends ConsumerStatefulWidget {
  const SamdevTemplateApp({super.key});

  @override
  ConsumerState<SamdevTemplateApp> createState() => _SamdevTemplateAppState();
}

class _SamdevTemplateAppState extends ConsumerState<SamdevTemplateApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authNotifier.notifier).checkAuthStatus();
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.read(appRouterProvider);
    final config = locator<AppConfig>();
    return DefaultTextStyle(
      style: const TextStyle(color: AppTypography.defaultColor),
      child: AuthObserver(
        child: UnfocusWrapper(
          child: OverlaySupport.global(
            child: MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: config.appName,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: ThemeMode.light,
              routerConfig: router.config(),
              builder: (context, child) {
                final mediaQuery = MediaQuery.of(context);
                const designWidth = 390.0;
                final widthScale = mediaQuery.size.width / designWidth;
                final rawScale = widthScale * mediaQuery.textScaler.scale(1);
                final adjustedScale = rawScale.clamp(0.92, 1.15);

                return MediaQuery(
                  data: mediaQuery.copyWith(
                    textScaler: TextScaler.linear(adjustedScale),
                  ),
                  child: child!,
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

@RoutePage()
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _opacity = Tween<double>(begin: 0, end: 1).animate(_controller);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      if (!mounted) return;
      await _controller.forward();

      await Future<void>.delayed(const Duration(milliseconds: 1000));
      if (!mounted) return;
      ref.read(authNotifier.notifier).setSplashAnimationCompleted();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [context.colors.vpPrimary, context.colors.vpSecondary],
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Opacity(
                opacity: _opacity.value,
                child: Assets.images.fullLogoPng.image(),
              );
            },
          ),
        ),
      ),
    );
  }
}
