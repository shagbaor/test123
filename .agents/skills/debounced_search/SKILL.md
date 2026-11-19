# Debounced Search

- Debounce user-typed search input (300–500ms) to avoid spamming the API on every keystroke.
- Cancel the previous debounce timer on each new input.
- Guard with `if (!mounted) return;` after async search completes.
- Handle empty query immediately without debounce.

## Pattern Overview

A `Timer?` field in the notifier holds the active debounce. On each keystroke:
1. Update `query` in state immediately (so the input field reflects the text).
2. Cancel any existing timer.
3. If query is empty, clear results immediately and return.
4. Set loading state.
5. Start a new timer. On fire: call the repo, check `mounted`, update state.

## Complete Example

```dart
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchNotifier extends AuthBoundNotifier<SearchState> {
  SearchNotifier(this._repo, Ref ref) : super(ref, const SearchState()) {
    initialize();
  }

  final ItemRepository _repo;
  Timer? _debounceTimer;

  void search(String query) {
    // 1. Update query in state so UI reflects current input
    state = state.copyWith(query: query);

    // 2. Cancel any pending debounce
    _debounceTimer?.cancel();

    // 3. Empty query → clear results immediately, no API call
    if (query.trim().isEmpty) {
      state = state.copyWith(items: [], isLoading: false);
      return;
    }

    // 4. Show loading indicator
    state = state.copyWith(isLoading: true);

    // 5. Debounce the actual search
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      if (!mounted) return;
      final result = await _repo.searchItems(query.trim());
      if (!mounted) return;

      state = state.copyWith(
        isLoading: false,
        items: result.data ?? const [],
      );
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}
```

## Key Details

### Timer Field

Declare as `Timer?` — nullable, starts null. Cancel in `dispose()` to prevent callbacks firing after the notifier is destroyed.

### Two `mounted` Guards

```dart
_debounceTimer = Timer(const Duration(milliseconds: 500), () async {
  if (!mounted) return;          // guard 1: before the await
  final result = await _repo.searchItems(query.trim());
  if (!mounted) return;          // guard 2: after the await
  // ...
});
```

The first guard catches disposal between timer fire and the async call. The second catches disposal while the repo call is in-flight. Both are necessary.

### Empty Query Short-Circuit

```dart
if (query.trim().isEmpty) {
  state = state.copyWith(items: [], isLoading: false);
  return;
}
```

Clear results immediately — no debounce, no API call. The user pressed backspace to empty the field; show the empty state instantly.

### Debounce Duration

- **300ms** for fast local search or high-frequency input.
- **500ms** for remote API calls where each request has real cost.
- Pick one and be consistent across the app.

## Wiring in the UI

```dart
TextField(
  onChanged: (value) => ref.read(searchProvider.notifier).search(value),
)
```

The notifier owns the debounce logic. The widget just forwards raw text on every keystroke.

## Rules

- Never call the API directly from `onChanged`. Always go through the notifier's debounced search method.
- Cancel the previous timer on each new input — don't let stale results overwrite fresh ones.
- Always guard with `if (!mounted) return;` after any `await` inside the timer callback.
- Clear results immediately for empty queries — don't debounce the clear.
- Call `_debounceTimer?.cancel()` in `dispose()` to prevent post-dispose callbacks.
