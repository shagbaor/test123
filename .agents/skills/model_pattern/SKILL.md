# Data Model Pattern

- All model fields are nullable unless guaranteed present by the API contract.
- Use `fromJson` / `toJson` with null-safe casts (`as Type?`).
- Parse `DateTime` with explicit null checks — never call `.toIso8601String()` on a nullable.
- Use the sentinel pattern in `copyWith` to distinguish "set to null" from "leave unchanged".

## Model Shape

Models are immutable classes with a `const` constructor. One class per file,
named `<thing>.dart` (not `<thing>_model.dart`):

```dart
class ActivityItem {
  const ActivityItem({
    required this.id,
    required this.title,
    this.createdAt,
  });

  final String id;
  final String title;
  final DateTime? createdAt;
}
```

## fromJson / toJson

Use explicit null-safe casts. Parse `DateTime` from strings with a null guard:

```dart
factory ActivityItem.fromJson(Map<String, dynamic> json) {
  return ActivityItem(
    id: json['id'] as String,
    title: json['title'] as String,
    createdAt: json['created_at'] != null
        ? DateTime.parse(json['created_at'] as String)
        : null,
  );
}

Map<String, dynamic> toJson() => {
      'id': id,
      'title': title,
      'created_at': createdAt?.toIso8601String(),
    };
```

## Nested Object Parsing

```dart
factory Order.fromJson(Map<String, dynamic> json) {
  return Order(
    id: json['id'] as String,
    customer: json['customer'] != null
        ? Customer.fromJson(json['customer'] as Map<String, dynamic>)
        : null,
  );
}
```

## Sentinel Pattern for `copyWith`

When a field is nullable, `copyWith({Type? field})` cannot distinguish "passed
`null`" from "omitted". Use a private sentinel:

```dart
const _sentinel = Object();

class ActivityFeedState {
  const ActivityFeedState({this.items = const [], this.meta, this.error});

  final List<ActivityItem> items;
  final PageMeta? meta;
  final String? error;

  ActivityFeedState copyWith({
    List<ActivityItem>? items,
    Object? meta = _sentinel,
    Object? error = _sentinel,
  }) {
    return ActivityFeedState(
      items: items ?? this.items,
      meta: identical(meta, _sentinel) ? this.meta : meta as PageMeta?,
      error: identical(error, _sentinel) ? this.error : error as String?,
    );
  }
}
```

## PaginatedResult and PageMeta

```dart
class PaginatedResult<T> {
  const PaginatedResult({required this.items, required this.meta});
  final List<T> items;
  final PageMeta meta;
}

class PageMeta {
  const PageMeta({required this.page, required this.totalPages});
  final int page;
  final int totalPages;
  bool get hasMore => page < totalPages;
  int get nextPage => page + 1;
}
```

## File Organization

- Domain models in `models/<thing>.dart` inside the feature folder.
- DTOs (API shapes that differ from domain) in `dtos/<thing>_dto.dart`.
- Convert via extension: `DtoX.toDomain()`.

## Rules

- One class per file. Name `<thing>.dart`, not `<thing>_model.dart`.
- All fields nullable unless API-guaranteed present.
- Always provide `fromJson` and `toJson` with `as Type?` casts.
- Never call `.toIso8601String()` on `DateTime?` without a null check.
- Use sentinel pattern for `copyWith` on nullable fields that may be cleared.
- DTOs in `dtos/`, domain models in `models/`. Convert via `DtoX.toDomain()`.
