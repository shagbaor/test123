# Enum Pattern

- Use `SCREAMING_SNAKE_CASE` for enum values.
- Always provide a `fromString()` factory with a fallback default.
- Serialize with `.name`, deserialize with `fromString()`.
- Attach UI metadata (label, color, icon) via computed properties using `switch`.

## Value Naming

Enum values use `SCREAMING_SNAKE_CASE`. Suppress the lint at the file level:

```dart
// ignore_for_file: constant_identifier_names

enum TransactionStatus {
  PENDING,
  PROCESSING,
  COMPLETED,
  FAILED,
  CANCELLED,
}
```

## fromString Factory

Always provide a `fromString()` factory that parses API strings and falls back
to a sensible default. Never throw on unknown values:

```dart
enum TransactionStatus {
  PENDING,
  PROCESSING,
  COMPLETED,
  FAILED,
  CANCELLED;

  static TransactionStatus fromString(String? value) {
    return TransactionStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionStatus.PENDING,
    );
  }
}
```

## Serialization

Use `.name` for JSON encoding and `fromString()` for decoding:

```dart
// toJson
json['status'] = transaction.status.name;

// fromJson
status: TransactionStatus.fromString(json['status'] as String?),
```

## Computed Properties

Attach UI-facing metadata through getters that switch on the value. This keeps
presentation logic out of widgets:

```dart
enum TransactionStatus {
  PENDING,
  PROCESSING,
  COMPLETED,
  FAILED,
  CANCELLED;

  static TransactionStatus fromString(String? value) {
    return TransactionStatus.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionStatus.PENDING,
    );
  }

  String get label => switch (this) {
        PENDING => 'Pending',
        PROCESSING => 'Processing',
        COMPLETED => 'Completed',
        FAILED => 'Failed',
        CANCELLED => 'Cancelled',
      };

  Color get color => switch (this) {
        PENDING => Colors.orange,
        PROCESSING => Colors.blue,
        COMPLETED => Colors.green,
        FAILED => Colors.red,
        CANCELLED => Colors.grey,
      };

  IconData get icon => switch (this) {
        PENDING => Icons.hourglass_empty,
        PROCESSING => Icons.sync,
        COMPLETED => Icons.check_circle,
        FAILED => Icons.error,
        CANCELLED => Icons.cancel,
      };
}
```

## File Placement

- **Small enums** (≤ 5 values, tightly coupled to one model) go in the model
  file itself.
- **Large enums** or enums shared across features go in
  `<feature>_enums.dart` at the feature root:

```dart
// lib/features/payments/payment_enums.dart
// ignore_for_file: constant_identifier_names

enum TransactionStatus { PENDING, PROCESSING, COMPLETED, FAILED, CANCELLED; ... }
enum PaymentMethod { CARD, BANK_TRANSFER, MOBILE_MONEY; ... }
```

## Rules

- Always add `// ignore_for_file: constant_identifier_names` at the top of
  enum files with `SCREAMING_SNAKE_CASE` values.
- Always provide a `fromString()` factory with a non-throwing fallback.
- Serialize with `.name`, never `.toString()` (which includes the type prefix).
- Keep label/color/icon in the enum, not in the widget.
- Small enums in the model file; large enums in `<feature>_enums.dart`.
