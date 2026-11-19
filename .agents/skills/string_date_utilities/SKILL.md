---
name: string_date_utilities
title: String and Date Utilities
description: Extension methods for string manipulation, date arithmetic, screen-proportional sizing, and number formatting.
---

# String, Date, and Number Extensions

Place reusable extensions in `lib/core/extension/` with descriptive filenames.
Extensions are pure functions with no side effects — safe to use anywhere in
the app.

## File Layout

```
lib/core/extension/
├── string_extensions.dart
├── date_time_extensions.dart
├── num_extensions.dart
├── int_extensions.dart
├── double_extensions.dart
└── context_extensions.dart   # theme access (see theming_system skill)
```

## Rules

- **One file per type.** Keep `String` extensions in `string_extensions.dart`,
  `DateTime` in `date_time_extensions.dart`, numbers in `num_extensions.dart` /
  `int_extensions.dart` / `double_extensions.dart`.
- **Pure functions only.** Extensions must not depend on `BuildContext`, providers,
  or any mutable global state. If you need theme, use `context.colors` from
  `context_extensions.dart` — never `Theme.of(context)` inside a non-context
  extension.
- **Null-safe.** Return `String?` or `null` where the result is semantically
  absent (e.g., `nullIfBlank`). Never return empty string when `null` is
  clearer.
- **Screen-proportional sizing** uses the design artboard dimensions
  (e.g., 390×844) and reads physical screen size from `PlatformDispatcher` — no
  `BuildContext` required.

## String Extensions

```dart
extension StringExtension on String {
  bool get isBlank => trim().isEmpty;
  bool get isNotBlank => !isBlank;

  String get capitalize {
    if (isBlank) return this;
    final normalized = trim();
    return '${normalized[0].toUpperCase()}${normalized.substring(1)}';
  }

  String get titleCase {
    if (isBlank) return '';
    return trim()
        .split(RegExp(r'[\s_\-]+'))
        .where((w) => w.isNotEmpty)
        .map((w) => w.capitalize)
        .join(' ');
  }

  String get initials {
    if (isBlank) return '';
    final words = trim()
        .split(RegExp(r'[\s_\-]+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '';
    if (words.length == 1) {
      return words.first.substring(0, words.first.length >= 2 ? 2 : 1)
          .toUpperCase();
    }
    return '${words.first[0]}${words.last[0]}'.toUpperCase();
  }

  String get snakeCase => trim()
      .replaceAllMapped(RegExp('([a-z0-9])([A-Z])'),
          (m) => '${m.group(1)}_${m.group(2)}')
      .toLowerCase()
      .replaceAll(RegExp('[^a-z0-9]+'), '_')
      .replaceAll(RegExp('_+'), '_')
      .replaceAll(RegExp(r'^_+|_+$'), '');

  String get kebabCase => snakeCase.replaceAll('_', '-');

  String? get nullIfBlank => isBlank ? null : this;
}
```

Usage:

```dart
'hello world'.capitalize;       // 'Hello world'
'hello_world'.titleCase;        // 'Hello World'
'John Doe'.initials;            // 'JD'
'firstName'.snakeCase;          // 'first_name'
'hello world'.kebabCase;        // 'hello-world'
'  '.nullIfBlank;               // null
```

## DateTime Extensions

```dart
extension DateTimeExtension on DateTime {
  DateTime get startOfDay => DateTime(year, month, day);
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
  DateTime get startOfWeek => startOfDay.subtract(Duration(days: weekday - 1));
  DateTime get endOfWeek => startOfWeek.add(const Duration(days: 6));

  bool get isToday => isSameDateAs(DateTime.now());
  bool get isInPastDay => startOfDay.isBefore(DateTime.now().startOfDay);
  bool get isInFutureDay => startOfDay.isAfter(DateTime.now().startOfDay);

  bool isSameDateAs(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  String get weekdayShort => ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][weekday - 1];
  String get monthShort =>
      ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'][month - 1];

  String get ordinalDay {
    final r10 = day % 10;
    final r100 = day % 100;
    if (r10 == 1 && r100 != 11) return '${day}st';
    if (r10 == 2 && r100 != 12) return '${day}nd';
    if (r10 == 3 && r100 != 13) return '${day}rd';
    return '${day}th';
  }

  String get ordinalFormat => '$weekdayShort, $monthShort $ordinalDay';

  String get weekId {
    final monday = startOfWeek;
    return '${monday.year}-${monday.month.toString().padLeft(2, '0')}-'
        '${monday.day.toString().padLeft(2, '0')}';
  }
}
```

Usage:

```dart
final now = DateTime(2025, 6, 15);
now.startOfDay;          // 2025-06-15 00:00:00.000
now.isToday;             // true (if today is June 15)
now.weekdayShort;        // 'Sun'
now.ordinalDay;          // '15th'
now.ordinalFormat;       // 'Sun, Jun 15th'
now.weekId;              // '2025-06-09' (Monday of that week)
```

## Number Extensions

Screen-proportional sizing from a 390×844 design artboard — no `BuildContext`
needed:

```dart
extension NumExtension on num {
  static const double _designWidth = 390;
  static const double _designHeight = 844;

  double get sw => (this / _designWidth) * _screenWidth;
  double get sh => (this / _designHeight) * _screenHeight;

  double get _screenWidth =>
      PlatformDispatcher.instance.views.first.physicalSize.width /
      PlatformDispatcher.instance.views.first.devicePixelRatio;
  double get _screenHeight =>
      PlatformDispatcher.instance.views.first.physicalSize.height /
      PlatformDispatcher.instance.views.first.devicePixelRatio;

  String get formatCurrency {
    return '₦${toStringAsFixed(0).replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]},',
    )}';
  }

  Duration get hours => Duration(hours: round());
  Duration get minutes => Duration(minutes: round());
  Duration get seconds => Duration(seconds: round());
}
```

```dart
extension IntExtension on int {
  String get ordinal {
    final r10 = this % 10;
    final r100 = this % 100;
    if (r10 == 1 && r100 != 11) return '${this}st';
    if (r10 == 2 && r100 != 12) return '${this}nd';
    if (r10 == 3 && r100 != 13) return '${this}rd';
    return '${this}th';
  }
}

extension DoubleExtension on double {
  double toPrecision(int fractionDigits) =>
      double.parse(toStringAsFixed(fractionDigits));

  String percentLabel({int fractionDigits = 0}) =>
      '${(this * 100).toStringAsFixed(fractionDigits)}%';
}
```

Usage:

```dart
16.sw;                    // 16 logical px scaled to screen width
48.sh;                    // 48 logical px scaled to screen height
1500.formatCurrency;      // '₦1,500'
3.14159.toPrecision(2);   // 3.14
0.856.percentLabel();     // '86%'
1.ordinal;                // '1st'
5.hours;                  // Duration(hours: 5)
```

## Cross-Reference

For `context.colors` and `context.typography` theme access, see the
`theming_system` skill. Do not use `Theme.of(context)` inside extension files
that don't take a `BuildContext` parameter.
