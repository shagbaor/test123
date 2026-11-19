import 'package:intl/intl.dart';

extension DateTimeFormatting on DateTime {
  String get ordinalFormat {
    String suffix;
    final dayOfMonth = day;

    if (dayOfMonth >= 11 && dayOfMonth <= 13) {
      suffix = 'th';
    } else {
      suffix = switch (dayOfMonth % 10) {
        1 => 'st',
        2 => 'nd',
        3 => 'rd',
        _ => 'th',
      };
    }

    final dayName = DateFormat('EEEE').format(this);
    final monthName = DateFormat('MMM').format(this);
    final yearName = DateFormat('yyyy').format(this);

    return '$dayName, $dayOfMonth$suffix $monthName, $yearName';
  }

  DateTime get startOfDay => DateTime(year, month, day);

  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  String get weekId {
    final week = subtract(Duration(days: weekday - 1));
    return week.toIso8601String().split('T').first;
  }

  String get readableFormat {
    String suffix;
    final dayOfMonth = day;

    if (dayOfMonth >= 11 && dayOfMonth <= 13) {
      suffix = 'th';
    } else {
      suffix = switch (dayOfMonth % 10) {
        1 => 'st',
        2 => 'nd',
        3 => 'rd',
        _ => 'th',
      };
    }

    final dayName = DateFormat('EEEE').format(this);
    final monthName = DateFormat('MMMM').format(this);

    return '$dayName $dayOfMonth$suffix of $monthName';
  }

  String get timeFormat {
    return DateFormat('h:mm a').format(this);
  }
}
