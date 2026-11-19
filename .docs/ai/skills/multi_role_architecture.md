---
name: multi_role_architecture
title: Multi-Role Architecture (Buyer, Seller, Rider)
description: How to build centralized role-aware features for Vorapicks' three-user-type single app.
---

# Multi-Role Architecture (Buyer, Seller, Rider)

Vorapicks is a **single app** serving three distinct user types: **Buyer**, **Seller**, and **Rider**. One user account can hold multiple roles and switch between them. This skill defines the canonical patterns for handling role-aware code without duplication or coupling.

## Core Principle: Centralized, Not Duplicated

- **NEVER** create separate feature folders per role (no `features/buyer/`, `features/seller/`, `features/rider/`).
- **NEVER** duplicate login, onboarding, settings, or profile screens per role.
- **NEVER** create separate routers, cores, or API clients per role.
- Everything stays in **one centralized codebase**. Role logic lives at boundaries: routing, API endpoints, dashboard content, and UI rendering.

## Role Model

```dart
enum UserRole { buyer, seller, rider }
```

The `AuthUser` model carries role information:

```dart
class AuthUser {
  final UserRole role;              // Currently active role
  final List<UserRole> availableRoles; // All roles this user can access
}
```

## Auth State with Role Awareness

`AppAuthState` carries role data alongside auth lifecycle:

```dart
class AppAuthState {
  final AAuthState status;
  final UserRole? selectedRole;       // Role user is currently operating as
  final List<UserRole> availableRoles; // Roles available to this user
}
```

## Role Resolution Flow

1. **Login/Onboarding**: User selects a role during onboarding (tabs: Buyer/Seller/Rider). The selected role is passed to `signInDemo(role: selectedRole)`.
2. **Session Restore**: `restoreSession()` returns the user with their last active role.
3. **Role Selection**: If a user has multiple roles and no role is selected, `AppFlowResolver` routes them to `RoleSelectionPage`.
4. **Role Switching**: User can switch roles from settings/profile, which updates `AppAuthState.selectedRole` and triggers `router.replaceAll()`.

## Role-Aware Routing

### AppFlowResolver

The flow resolver checks if role selection is needed before routing to dashboard:

```dart
ResolvedAppFlow resolve(AppAuthState state) {
  if (_needsRoleSelection(state)) {
    return ResolvedAppFlow(destination: AppFlowDestination.roleSelection);
  }
  return ResolvedAppFlow(
    destination: AppFlowDestination.dashboard,
    selectedRole: state.selectedRole ?? _defaultRole(state),
  );
}
```

### Route Guards

Use `RoleGuard` to protect role-exclusive routes:

```dart
AutoRoute(
  page: DeliveryManagementRoute.page,
  guards: [
    AuthGuard(ref),
    RoleGuard(ref, {UserRole.rider}),
  ],
),

AutoRoute(
  page: InventoryRoute.page,
  guards: [
    AuthGuard(ref),
    RoleGuard(ref, {UserRole.seller}),
  ],
),
```

`RoleGuard` checks both auth state AND current role. If either fails, it redirects to the appropriate flow.

## Role-Aware Providers

### currentRoleProvider

Use this provider anywhere in the app to get the active role:

```dart
final role = ref.watch(currentRoleProvider);
```

### availableRolesProvider

Use this to know what roles the current user can switch to:

```dart
final roles = ref.watch(availableRolesProvider);
```

## Role-Aware Notifiers

Notifiers should be **role-aware but NOT duplicated**. One notifier, switch behavior by role:

```dart
class DashboardNotifier extends AuthBoundNotifier {
  @override
  Future<void> load() async {
    final role = ref.read(currentRoleProvider);
    switch (role) {
      case UserRole.buyer:
        return _loadBuyerDashboard();
      case UserRole.seller:
        return _loadSellerDashboard();
      case UserRole.rider:
        return _loadRiderDashboard();
    }
  }
}
```

**Why:** One notifier, role-switched behavior. No duplication. Clean.

## Role-Aware Repositories

Repositories should NOT be role-specific. The API endpoints differ, but the repository contract stays the same:

```dart
abstract class OrdersRepo {
  Future<ApiResponse<List<Order>>> getOrders();
}

class OrdersRepoImpl implements OrdersRepo {
  final UserRole _role; // Injected or read from session

  @override
  Future<ApiResponse<List<Order>>> getOrders() {
    final endpoint = _roleEndpoint[_role];
    return apiClient.get<List<Order>>(endpoint);
  }

  static const _roleEndpoint = {
    UserRole.buyer: '/buyer/orders',
    UserRole.seller: '/seller/orders',
    UserRole.rider: '/rider/deliveries',
  };
}
```

## Role-Aware UI

### Onboarding

Onboarding shows role tabs at the top. Each role has different slides:

```dart
List<OnboardingSlide> _getSlidesForRole(UserRole role) {
  switch (role) {
    case UserRole.buyer: return _buyerSlides;
    case UserRole.seller: return _sellerSlides;
    case UserRole.rider: return _riderSlides;
  }
}
```

### HomeShell / Bottom Navigation

Bottom nav items change based on the active role:

```dart
final role = ref.watch(currentRoleProvider);
final tabs = _tabsForRole(role);
```

### Dashboard

Dashboard content adapts to the active role. Use the same page, different widgets:

```dart
Widget _buildDashboardContent(UserRole role) {
  switch (role) {
    case UserRole.buyer: return const BuyerDashboardContent();
    case UserRole.seller: return const SellerDashboardContent();
    case UserRole.rider: return const RiderDashboardContent();
  }
}
```

## Role Switching

When a user switches roles:

1. Update `AuthUser.role` via `userProfileProvider`
2. Update `AppAuthState.selectedRole` via `authNotifier.selectRole(role)`
3. The `AuthObserver` detects the state change and calls `router.replaceAll()`
4. All `autoDispose` providers are invalidated automatically

```dart
Future<void> selectRole(UserRole role) async {
  final userProfile = ref.read(userProfileProvider);
  if (!userProfile.availableRoles.contains(role)) return;

  ref.read(userProfileProvider.notifier).state = userProfile.copyWith(role: role);
  ref.read(authNotifier.notifier).selectRole(role);
}
```

## Network Layer and Tokens

### Token Strategy

- **Single token per session**, not per role. The token identifies the user, not the role.
- Role is sent as a **request header** or **query parameter** for role-specific endpoints.
- The `SessionBarrierInterceptor` does NOT need role awareness; it only gates on session validity.

### Role-Specific Headers

When making API calls, include the current role:

```dart
Future<ApiResponse<T>> _roleAwareGet<T>(String path) {
  final role = ref.read(currentRoleProvider);
  return apiClient.get<T>(path, queryParameters: {'role': role.name});
}
```

## Feature Organization

```
features/
  auth/                    # Shared by all roles
  dashboard/               # Role-aware (shows different content per role)
  orders/                  # Shared concept, role-specific behavior
  profile/                 # Shared
  settings/                # Shared (includes role switcher)
  delivery_management/     # Rider-only (guarded with RoleGuard)
  inventory/               # Seller-only (guarded with RoleGuard)
  buyer_orders/            # Buyer-only (guarded with RoleGuard)
```

## Rules

- **Do NOT** create separate feature folders per role.
- **Do NOT** duplicate login/auth screens per role.
- **Do NOT** create separate routers per role.
- **Do NOT** hardcode role checks in UI widgets (use `currentRoleProvider`).
- **Do NOT** make repositories role-specific (keep them centralized, switch endpoints internally).
- **Do NOT** store separate tokens per role (one token, role in header/query).
- **Do NOT** bypass `AppFlowResolver` for role-based navigation decisions.
- **Do NOT** mutate `AppAuthState.selectedRole` directly; always go through `authNotifier.selectRole()`.
- **Do** use `RoleGuard` for protecting role-exclusive routes.
- **Do** use `currentRoleProvider` for reading the active role anywhere.
- **Do** keep role logic at boundaries: routing, API endpoints, dashboard content.
- **Do** invalidate state on role switch so stale data from the previous role does not leak.

<!-- samdev migrate start: skills/multi_role_architecture.md -->
## Samdev template additions

- Source: `templates/ai/skills/multi_role_architecture.md`
- Managed by `samdev ai migrate`; this block is regenerated from the template docs and preserves the existing project content outside the block.

# Multi-Role Architecture

**OPTIONAL** — only apply this skill when the app serves multiple distinct user roles (e.g. buyer/seller, driver/rider, admin/member).

- One codebase, one feature tree, one router. Never duplicate features per role.
- Never create `features/buyer/`, `features/seller/` — keep a single `features/orders/` with role-aware logic inside.
- Never duplicate login, onboarding, or settings per role.

## Core Types

  const AppAuthState({
    required this.status,
    this.user,
    this.selectedRole,
    this.availableRoles = const [],
  });

  final User? user;
  final UserRole? selectedRole;
  final List<UserRole> availableRoles;

## Role Provider

Derive the active role from auth state:

final currentRoleProvider = Provider<UserRole?>((ref) {
  final auth = ref.watch(appAuthStateProvider);
  return auth.selectedRole;
});

## Role Guard

class RoleGuard extends AutoRouteGuard {
  RoleGuard(this.ref, this.requiredRoles);
  final Ref ref;
  final Set<UserRole> requiredRoles;

  void onNavigation(NavigationResolver resolver, StackRouter router) {
    if (role == null || !requiredRoles.contains(role)) {
      router.replaceAll(const DashboardRoute());
      resolver.next(false);
      return;
    resolver.next();

Attach to routes alongside `AuthGuard`:

  page: RiderDeliveriesRoute.page,
  guards: [AuthGuard(ref), RoleGuard(ref, {UserRole.rider})],

One notifier per feature. Switch behavior inside the notifier, not by creating duplicate notifiers:

@injectable
class OrdersNotifier extends _$OrdersNotifier {
  OrdersNotifier(this._repo);

  final OrdersRepo _repo;

  Future<List<Order>> build() => _load();

  Future<List<Order>> _load() {
        return _repo.getBuyerOrders();
        return _repo.getSellerOrders();
        return _repo.getRiderDeliveries();
      default:
        return Future.value([]);

## Role-Aware Repos

One repo implementation. Map endpoints by role internally:

@LazySingleton(as: OrdersRepo)
  OrdersRepoImpl(this._dio);
  final Dio _dio;

  static const _endpoints = {

  Future<List<Order>> getOrders(UserRole role) async {
    final response = await _dio.get(_endpoints[role]!);
    return (response.data as List).map(Order.fromJson).toList();

## Role-Specific Shell

Switch bottom navigation items by role in `home_shell_page.dart`:

final navItems = switch (ref.watch(currentRoleProvider)) {
  UserRole.rider => const [
      BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Deliveries'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
  UserRole.seller => const [
      BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Products'),
      BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Orders'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
  _ => const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Orders'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),

When a user has multiple available roles, provide a `selectRole` method:

  final notifier = ref.read(appAuthStateProvider.notifier);
  await notifier.updateRole(role);
  // Invalidate all role-dependent state
  ref.invalidateSelf();
  // AuthObserver reacts and rebuilds the route stack

## Token Strategy

- One auth token per session. Never issue separate tokens per role.
- Send the active role as a request header or query parameter:

dio.interceptors.add(InterceptorsWrapper(
  onRequest: (options, handler) {
    final role = locator<Ref>().read(currentRoleProvider);
    if (role != null) {
      options.headers['X-User-Role'] = role.name;
    handler.next(options);
  },
));

## State Invalidation on Role Switch

When the role changes, invalidate every role-dependent provider to prevent stale data leaking across roles:

ref.listen(currentRoleProvider, (prev, next) {
  if (prev != next) {
    ref.invalidate(ordersProvider);
    ref.invalidate(notificationsProvider);
    ref.invalidate(profileProvider);
});

## Anti-Patterns

- Do not create `features/buyer_orders/` and `features/seller_orders/` — use one `features/orders/` with role branching.
- Do not duplicate the login flow — one login screen, role selection after auth if needed.
- Do not store role in a separate auth token — embed it in the existing session.
- Do not skip state invalidation on role switch — stale data from the previous role will leak.

<!-- samdev migrate end: skills/multi_role_architecture.md -->
