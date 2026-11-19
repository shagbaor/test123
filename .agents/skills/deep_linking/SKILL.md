---
name: deep_linking
title: Deep Linking
description: Deferred deep link handling with session-aware routing. OPTIONAL — only for apps with deep linking.
---

# Deep Linking

> **OPTIONAL** — only for apps that support deep links or push-to-page navigation.

Deep links must never route immediately on cold start. The subsystem receives
the link, wraps it in a `DeeplinkIntent`, queues it in a notifier, and an
observer widget processes the queue only after auth and session are ready.

## Core Components

- `DeepLinkService` — listens for incoming URIs (initial + stream), parses
  them into `DeeplinkIntent`, and pushes them onto a global stream.
- `DeeplinkIntent` — immutable value object carrying the target path, auth
  requirement, user targeting, and extra payload data.
- `DeeplinkNotifier` — a `StateNotifier<List<DeeplinkIntent>>` that holds the
  pending queue. Provides `addIntent`, `consumeIntent`, `clearFlushableIntents`,
  and `discardMismatchedUsers`.
- `DeeplinkObserver` — a transparent `ConsumerStatefulWidget` placed high in
  the tree that listens to the queue and auth state, then routes when safe.

## Rules

- **Never route on cold start.** The observer must wait until auth state exits
  `uninitialized` / `bootstrapping` / `bootstrapBlocked` and the splash
  animation completes.
- **Queue unprocessable intents.** If auth isn't ready or the intent requires
  auth but the user is logged out, hold the intent in the notifier — do not
  discard it.
- **Flush on logout.** Intents with `flushOnLogout = true` are cleared when the
  user signs out so they don't replay for a different account.
- **Target-user validation.** If an intent carries `targetUserId` and the
  current user doesn't match, consume and discard it silently.
- **Consume before navigating.** Remove the intent from the queue before calling
  the router to prevent replay on hot reload or widget unmount.
- **Defer navigation.** Use `Future.delayed(Duration.zero, ...)` to escape the
  Riverpod listener cycle before calling the router.

## DeeplinkIntent

```dart
@immutable
class DeeplinkIntent {
  const DeeplinkIntent({
    required this.path,
    this.requiresAuth = true,
    this.flushOnLogout = true,
    this.targetUserId,
    this.extraData,
  });

  final String path;
  final bool requiresAuth;
  final bool flushOnLogout;
  final String? targetUserId;
  final Map<String, dynamic>? extraData;
}
```

Key fields:
- `requiresAuth` — when `true`, the observer holds the intent until the user is
  authenticated. Set to `false` for public routes like onboarding.
- `flushOnLogout` — when `true`, the intent is removed on sign-out.
- `targetUserId` — optional user-scoping; mismatched intents are discarded.

## DeepLinkService — URI Parsing

```dart
@lazySingleton
class DeepLinkService {
  DeepLinkService() : _appLinks = AppLinks();
  final AppLinks _appLinks;
  StreamSubscription<Uri>? _linkSubscription;

  Future<void> initialize() async {
    final initialLink = await _appLinks.getInitialLink();
    if (initialLink != null) _handleUri(initialLink);

    _linkSubscription = _appLinks.uriLinkStream.listen(_handleUri);
  }

  void _handleUri(Uri uri) {
    // Normalize scheme-based and universal links to a consistent path
    String path = (uri.scheme == 'http' || uri.scheme == 'https')
        ? uri.path
        : '${uri.host}${uri.path}';
    if (!path.startsWith('/')) path = '/$path';
    if (uri.query.isNotEmpty) path = '$path?${uri.query}';

    deeplinkStreamController.add(DeeplinkIntent(
      path: path,
      extraData: {'uri': uri.toString(), ...uri.queryParameters},
    ));
  }
}
```

## DeeplinkObserver — Session-Aware Routing

```dart
class DeeplinkObserver extends ConsumerStatefulWidget {
  const DeeplinkObserver({required this.child, super.key});
  final Widget child;

  @override
  ConsumerState<DeeplinkObserver> createState() => _DeeplinkObserverState();
}

class _DeeplinkObserverState extends ConsumerState<DeeplinkObserver> {
  @override
  Widget build(BuildContext context) {
    ref
      ..listen(deeplinkProvider, (_, intents) {
        if (intents.isNotEmpty) _processPendingIntents();
      })
      ..listen(appAuthStateProvider, (_, __) {
        _processPendingIntents();
      });
    return widget.child;
  }

  void _processPendingIntents() {
    final intents = ref.read(deeplinkProvider);
    if (intents.isEmpty) return;

    final authState = ref.read(appAuthStateProvider);
    // Hold until auth settles and splash animation completes
    if (authState.status == AAuthState.uninitialized ||
        authState.status == AAuthState.bootstrapping ||
        !authState.isSplashAnimationCompleted) {
      return;
    }

    final topIntent = intents.first;
    if (topIntent.requiresAuth &&
        authState.status != AAuthState.authenticated) {
      return; // hold for login
    }

    // Consume FIRST to prevent replay
    ref.read(deeplinkProvider.notifier).consumeIntent(topIntent);

    // Defer navigation out of the listener cycle
    Future.delayed(Duration.zero, () {
      if (!mounted) return;
      ref.read(appRouterProvider).navigatePath(topIntent.path);
    });
  }
}
```

## Wiring

1. Initialize `DeepLinkService` during app bootstrap (after session init).
2. Place `DeeplinkObserver` above the router but below the `MaterialApp` so it
   can access both the auth provider and the router.
3. The `deeplinkStreamController` is the global bridge — local notifications and
   push notifications both dispatch intents through it.
