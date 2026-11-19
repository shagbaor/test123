---
name: session_gating_and_refresh
title: Advanced Session Gating & Refresh
description: How to implement race-condition-safe API request gating during token refresh.
---

# Advanced Session Gating & Token Refresh

When building an application that uses short-lived access tokens and refresh tokens, you must protect against race conditions where multiple parallel requests fail simultaneously and trigger redundant token refreshes.

## Multi-Role Network Behavior

Vorapicks serves three user types (Buyer, Seller, Rider) with a **single token per session**:

- **One token identifies the user**, not the role. Do NOT store separate tokens per role.
- Role is communicated via **request headers** or **query parameters** for role-specific endpoints.
- The `SessionBarrierInterceptor` gates on session validity only; it does NOT need role awareness.
- Role-specific endpoint routing happens at the repository level, not the interceptor level.

### Role-Aware API Calls

```dart
// Repository-level role routing
Future<ApiResponse<List<Order>>> getOrders() {
  final endpoint = _endpointForRole[currentRole];
  return apiClient.get(endpoint);
}
```

### Token Strategy

- Single `Authorization: Bearer <token>` header for all requests.
- Role travels as `X-User-Role: buyer|seller|rider` header or `?role=buyer` query param.
- Token refresh does NOT change when role switches (same user, same token).

## Core Concepts

1. **The `Completer<void>` Pattern**: The `SessionManager` uses a single shared `Completer`. When the session enters `bootstrapping` (refreshing), the `Completer` is instantiated.
2. **The Interceptor Queue**: The `SessionBarrierInterceptor` intercepts all outgoing requests. If the session status is `bootstrapping`, it calls `await sessionManager.ready`. Since `ready` returns the `Completer.future`, all requests naturally queue up and wait.
3. **Dynamic Re-attachment**: Once the `Completer` resolves, the paused requests resume. The interceptor MUST dynamically read the *new* `Authorization` header from the base `Dio` instance and apply it to the paused `RequestOptions` before letting them proceed.

## Architectural Implementation

### 1. `SessionManager`

```dart
@LazySingleton(as: SessionManager)
class SessionManagerImpl implements SessionManager {
  SessionManagerImpl() : _completer = Completer<void>();

  Completer<void> _completer;
  SessionStatus _status = SessionStatus.bootstrapping;

  // ...
  Future<void> get ready {
    if (_status == SessionStatus.ready) return Future<void>.value();
    return _completer.future;
  }

  void markReady() {
    if (_status != SessionStatus.bootstrapping) return;
    _status = SessionStatus.ready;
    if (!_completer.isCompleted) _completer.complete();
  }
}
```

### 2. `SessionBarrierInterceptor`

```dart
class SessionBarrierInterceptor extends Interceptor {
  SessionBarrierInterceptor(this._sessionManager, this._dio);
  
  final SessionManager _sessionManager;
  final Dio _dio; // Must inject Dio to grab the updated headers

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // 1. Check bypass routes (e.g. /auth/)
    // 2. Switch on _sessionManager.status
    // 3. If bootstrapping:
    try {
      await _sessionManager.ready;
      
      // CRITICAL: Re-attach the new header
      final authHeader = _dio.options.headers['Authorization'];
      if (authHeader != null) {
        options.headers['Authorization'] = authHeader;
      }
      
      handler.next(options);
    } catch (e) {
      handler.reject(...); // Reject on session expiry
    }
  }
}
```

## Rules
- Never use a boolean flag and `Future.delayed` loop for pausing requests. Always use a `Completer`.
- Always pass `Dio` into the interceptor to fetch the updated configuration state.
- Do NOT create per-role token storage or per-role session managers.
- Do NOT add role logic to the session barrier interceptor; keep it focused on session validity.
- Role-specific headers should be added by repositories or a dedicated role header interceptor, not the session barrier.
