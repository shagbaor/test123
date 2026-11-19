import 'package:flutter_test/flutter_test.dart';
import 'package:vorapicks/app/app_flow.dart';
import 'package:vorapicks/features/auth/models/app_auth_state.dart';

void main() {
  group('AppFlowResolver', () {
    const resolver = AppFlowResolver();

    test('keeps user on splash before animation completes', () {
      final flow = resolver.resolve(const AppAuthState());
      expect(flow.destination, AppFlowDestination.splash);
    });

    test('routes unauthenticated users to onboarding after splash', () {
      final flow = resolver.resolve(
        const AppAuthState(
          status: AAuthState.unauthenticated,
          isSplashAnimationCompleted: true,
        ),
      );
      expect(flow.destination, AppFlowDestination.onboarding);
    });

    test('routes incomplete users to account setup', () {
      final flow = resolver.resolve(
        const AppAuthState(
          status: AAuthState.incomplete,
          isSplashAnimationCompleted: true,
        ),
      );
      expect(flow.destination, AppFlowDestination.accountSetup);
    });

    test('routes unverified users to email verification', () {
      final flow = resolver.resolve(
        const AppAuthState(
          status: AAuthState.unverified,
          isSplashAnimationCompleted: true,
          pendingEmail: 'verify@samdev.dev',
        ),
      );
      expect(flow.destination, AppFlowDestination.emailVerification);
      expect(flow.pendingEmail, 'verify@samdev.dev');
    });

    test('routes authenticated users to dashboard', () {
      final flow = resolver.resolve(
        const AppAuthState(
          status: AAuthState.authenticated,
          isSplashAnimationCompleted: true,
        ),
      );
      expect(flow.destination, AppFlowDestination.dashboard);
    });
  });
}
