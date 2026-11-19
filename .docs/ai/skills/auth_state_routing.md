---
name: auth_state_routing
title: Auth State Routing & Flow Resolution
description: How to wire authentication state reliably to the application router.
---

# Auth State Routing & Flow Resolution

Applications with authentication loops, onboarding flows, and protected routes require a central `AuthObserver` or `AppFlowResolver` to dictate navigation based on the user's current session state.

## Multi-Role Awareness

Vorapicks is a multi-role app (Buyer, Seller, Rider). The auth state carries role information:

```dart
class AppAuthState {
  final AAuthState status;
  final UserRole? selectedRole;
  final List<UserRole> availableRoles;
}
```

The `AppFlowResolver` considers both auth status AND role when resolving navigation:
- If authenticated but no role selected and multiple roles available → route to `RoleSelectionPage`.
- If authenticated with role selected → route to role-specific dashboard.

## Core Concepts

1. **`AppAuthState` Model**: Define a clear enum representing the exact lifecycle of the session:
   - `uninitialized`: App just started.
   - `bootstrapping`: Validating tokens or fetching profile.
   - `unauthenticated`: Logged out.
   - `unverified`: Account created but email/OTP not verified.
   - `incomplete`: Verified but missing required profile setup.
   - `authenticated`: Fully logged in and setup.

2. **The Flow Resolver**: A dedicated class or Riverpod provider that maps `AppAuthState` to a specific high-level flow (e.g., `AppFlow.auth`, `AppFlow.onboarding`, `AppFlow.main`, `AppFlow.roleSelection`).

3. **The Observer**: A generic `ConsumerWidget` that wraps the root `MaterialApp.router`. It listens to the `AppAuthState` provider. When the state changes, it asks the Flow Resolver for the correct flow, and immediately issues a `router.replaceAll()` to switch the navigation stack.

## Implementation Example

```dart
class AuthObserver extends ConsumerWidget {
  const AuthObserver({required this.child, super.key});
  
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<AppAuthState>(appAuthStateProvider, (previous, next) {
      if (previous == next) return;

      final flow = ref.read(appFlowResolverProvider).resolve(next);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(appRouterProvider).replaceAll(buildStackForFlow(flow));
      });
    });

    return child;
  }
}
```

## Rules
- Never perform navigation directly inside the API repository or the authentication notifier logic.
- Always use the `AuthObserver` (or similar router wrapper) reacting to state changes.
- Ensure `WidgetsBinding.instance.addPostFrameCallback` is used when issuing router commands during a build phase.
- Role switching must go through `authNotifier.selectRole()` which updates `AppAuthState` and triggers the observer.
- Do not mutate `AppAuthState.selectedRole` directly; always use the notifier.

<!-- samdev migrate start: skills/auth_state_routing.md -->
## Samdev template additions

- Source: `templates/ai/skills/auth_state_routing.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

2. **The Flow Resolver**: A dedicated class or Riverpod provider that maps `AppAuthState` to a specific high-level flow (e.g., `AppFlow.auth`, `AppFlow.onboarding`, `AppFlow.main`).

<!-- samdev migrate end: skills/auth_state_routing.md -->
