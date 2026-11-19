# State Class Query Patterns

- Add computed query methods directly on immutable state classes.
- Use getters for client-side filtering, grouping, and lookup — they never mutate.
- Keep heavy computation in getters only for small datasets; filter in the repo/notifier for large ones.

## Lookup by ID

Add a `byId` method on the state class so the UI and notifiers can resolve an item without scanning the list themselves:

```dart
class TransactionsState {
  const TransactionsState({this.items = const []});
  final List<TransactionItem> items;

  TransactionItem? byId(String id) {
    for (final item in items) {
      if (item.id == id) return item;
    }
    return null;
  }
}
```

Returns `null` when the item is not found. Callers guard with `if (item != null)`.

## Client-Side Text Filtering

Store the full list and a `query` string in state. Expose a `filteredItems` getter that computes the filtered view:

```dart
class TransactionsState {
  const TransactionsState({
    this.items = const [],
    this.query = '',
  });

  final List<TransactionItem> items;
  final String query;

  List<TransactionItem> get filteredItems {
    if (query.isEmpty) return items;
    final q = query.toLowerCase();
    return items
        .where((t) => t.name.toLowerCase().contains(q))
        .toList();
  }
}
```

- When `query` is empty, return the full list — no allocation.
- The notifier updates `query` via `copyWith`; the getter recomputes on access.
- This is efficient for lists under ~1000 items. For larger datasets, filter in the repository or notifier before setting state.

## Date Grouping for Sectioned Lists

Expose a `groupedByDate` getter that returns a `Map<String, List<T>>` keyed by a date label:

```dart
Map<String, List<TransactionItem>> get groupedByDate {
  final map = <String, List<TransactionItem>>{};
  for (final item in filteredItems) {
    map.putIfAbsent(item.dateLabel, () => []).add(item);
  }
  return map;
}
```

The UI iterates the map entries to render section headers + item lists:

```dart
final grouped = state.groupedByDate;
for (final entry in grouped.entries) {
  // entry.key → date label header
  // entry.value → items for that date
}
```

- Always group from `filteredItems`, not `items`, so filters apply to grouped output.
- `putIfAbsent` ensures each date label gets exactly one list.

## Sentinel Pattern for Nullable Error Clearing

When a state field is nullable (like `error`), `copyWith(error: null)` should clear it. Use a sentinel so the default preserves the existing value:

```dart
const _errorSentinel = Object();

class TransactionsState {
  const TransactionsState({this.items = const [], this.error});
  final List<TransactionItem> items;
  final String? error;

  TransactionsState copyWith({
    List<TransactionItem>? items,
    Object? error = _errorSentinel,
  }) {
    return TransactionsState(
      items: items ?? this.items,
      error: identical(error, _errorSentinel)
          ? this.error
          : error as String?,
    );
  }
}
```

- `state.copyWith()` preserves the existing error.
- `state.copyWith(error: null)` clears the error field.
- Cross-reference: see `state_management_riverpod` skill for the full sentinel explanation.

## Rules

- State classes are immutable. Query methods are getters that compute from existing fields — never mutate.
- Keep getters pure: no side effects, no async, no external calls.
- For datasets under ~1000 items, client-side filtering in getters is fine. For larger datasets, move filtering to the notifier or repository.
- Always derive grouped/filtered views from the canonical list, not from a stale snapshot.
