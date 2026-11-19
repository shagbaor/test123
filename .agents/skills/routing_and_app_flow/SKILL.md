# Routing and App Flow

- Use `auto_route` pages annotated with `@RoutePage()`.
- Protected routes should go through `AuthGuard`.
- App startup and route guards must both rely on `AppFlowResolver`.
- Do not hardcode navigation decisions in multiple places.

## Multi-Role Routing

Vorapicks serves three user types (Buyer, Seller, Rider) in one app. The router must be role-aware:

- `AppFlowResolver` checks if role selection is needed before routing to protected pages.
- `RoleSelectionPage` is shown when a user has multiple roles and no role is selected.
- `RoleGuard` protects role-exclusive routes by checking both auth state AND current role.
- `buildStackForFlow()` includes the `roleSelection` destination.

### Role Guard Usage

```dart
AutoRoute(
  page: DeliveryManagementRoute.page,
  guards: [AuthGuard(ref), RoleGuard(ref, {UserRole.rider})],
),
```

### Role-Aware Flow Resolution

```dart
ResolvedAppFlow resolve(AppAuthState state) {
  if (state.availableRoles.length > 1 && state.selectedRole == null) {
    return ResolvedAppFlow(destination: AppFlowDestination.roleSelection);
  }
  return ResolvedAppFlow(
    destination: AppFlowDestination.dashboard,
    selectedRole: state.selectedRole ?? _defaultRole(state),
  );
}
```

## Routing Flow

- The router owns navigation wiring, not the page widgets.
- The app flow resolver decides where the user should land based on auth, session state, AND role.
- `AuthGuard` should consult the same flow resolver that startup uses so route protection and app boot logic never drift apart.
- Role switching triggers `router.replaceAll()` through `AuthObserver` reacting to `AppAuthState` changes.

## Page Scaffolds

- Use `samdev scaffold page --route` when the page needs to be added to the router immediately.
- Use `samdev scaffold page --guarded` when the page must only be reachable after auth.
- Use `samdev scaffold page --with-notifier` when the page needs state orchestration alongside the route.
- For role-exclusive pages, add `RoleGuard` manually to the route definition after scaffolding.

## Rules

- Do not duplicate the auth destination logic in page code.
- Do not add manual router edits outside the generated route markers when the CLI can patch them for you.
- Keep startup redirects, guard redirects, and login/logout redirects aligned to one resolver contract.
- Do not bypass `AppFlowResolver` for role-based navigation decisions.
- Do not create separate routers or route tables per role.

<!-- samdev migrate start: skills/routing_and_app_flow.md -->
## Samdev template additions

- Source: `templates/ai/skills/routing_and_app_flow.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

- App startup, auth guards, and navigation redirects all flow through a single
  `AppFlowResolver` — never duplicate auth-navigation logic per page.
- Protected routes use `AuthGuard`; role-protected routes use `RoleGuard` (see
  `multi_role_architecture` skill).

## AppFlowResolver

The resolver maps the current `AppAuthState` to a `ResolvedAppFlow` that tells
the rest of the app where the user should land.

// app/app_flow.dart — AppFlowResolver.resolve()
  if (!state.isSplashAnimationCompleted ||
      state.status == AAuthState.uninitialized) {
    return const ResolvedAppFlow(destination: AppFlowDestination.splash);

  switch (state.status) {
    case AAuthState.uninitialized:
      return const ResolvedAppFlow(destination: AppFlowDestination.splash);
    case AAuthState.bootstrapping:
    case AAuthState.authenticated:
      return const ResolvedAppFlow(destination: AppFlowDestination.dashboard);
    case AAuthState.incomplete:
      return const ResolvedAppFlow(destination: AppFlowDestination.accountSetup);
    case AAuthState.unauthenticated:
      return const ResolvedAppFlow(destination: AppFlowDestination.onboarding);
    case AAuthState.unverified:
        destination: AppFlowDestination.emailVerification,
        pendingEmail: state.pendingEmail,

`ResolvedAppFlow.canAccessProtectedRoutes` returns `true` for `dashboard` and
`accountSetup` — the guard uses this to decide whether to let navigation
proceed or redirect.

## buildStackForFlow

A pure function that converts a `ResolvedAppFlow` into the route list the
router should replace its stack with.

// app/router.dart — buildStackForFlow()
List<PageRouteInfo<dynamic>> buildStackForFlow(ResolvedAppFlow flow) {
  switch (flow.destination) {
    case AppFlowDestination.splash:
      return [const SplashRoute()];
    case AppFlowDestination.onboarding:
      return [const OnboardingRoute()];
    case AppFlowDestination.dashboard:
      return [const DashboardRoute()];
    case AppFlowDestination.accountSetup:
      return [const AccountSetupRoute()];
    case AppFlowDestination.emailVerification:
      return [EmailVerificationRoute(email: flow.pendingEmail ?? '')];

## AuthObserver

A `ConsumerWidget` that wraps the app's root. It listens to
`appAuthStateProvider` and, on every auth-state change, resolves the new flow
and replaces the router stack. This is the **only** place that reacts to live
auth changes for navigation.

// core/base/auth_observer.dart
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

## AuthGuard

A route guard that runs before every guarded navigation. It resolves the
current auth state through the same `AppFlowResolver` and either allows the
navigation or redirects to the resolved destination.

// app/router.dart — AuthGuard
class AuthGuard extends AutoRouteGuard {
  AuthGuard(this.ref);
  final Ref ref;

  @override
  void onNavigation(NavigationResolver resolver, StackRouter router) {
    final authState = ref.read(appAuthStateProvider);
    final flow = ref.read(appFlowResolverProvider).resolve(authState);

    if (flow.canAccessProtectedRoutes) {
      // If user needs account setup, redirect there unless already on it.
      if (flow.destination == AppFlowDestination.accountSetup &&
          resolver.route.name != AccountSetupRoute.name) {
        router.replaceAll(buildStackForFlow(flow));
        resolver.next(false);
        return;
      resolver.next();
      return;

    router.replaceAll(buildStackForFlow(flow));
    resolver.next(false);

## RoleGuard

For multi-role apps, `RoleGuard` extends the auth check with role membership.
It sits alongside `AuthGuard` in the route definition. See the
`multi_role_architecture` skill for implementation details.

## Route Registration

Routes are declared in `AppRouterConfig.routes` inside `app/router.dart`. The
CLI patches routes between the `// scaffold-routes` and
`// scaffold-child-routes` markers — never hand-edit the generated `part` file.

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouterConfig extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: DashboardRoute.page, guards: [AuthGuard(ref)]),
      page: HomeShellRoute.page,
      guards: [AuthGuard(ref)],
      children: [
        // scaffold-child-routes:HomeShellRoute
      ],
    // scaffold-routes
  ];

- **Never** duplicate auth-destination logic in page code. All auth-driven
  navigation goes through `AppFlowResolver` → `buildStackForFlow` →
  `router.replaceAll`.
- **Never** add manual route entries outside the `// scaffold-routes` and
  `// scaffold-child-routes` markers — let the CLI patch them.
- **Never** put login/logout redirects in page `dispose` or `initState`. The
  `AuthObserver` handles all auth transitions.
- Keep startup redirects, guard redirects, and login/logout redirects aligned
  to the single resolver contract.
- Cross-reference `multi_role_architecture` for `RoleGuard` placement patterns.

<!-- samdev migrate end: skills/routing_and_app_flow.md -->
