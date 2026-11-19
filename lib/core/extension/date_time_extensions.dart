extension DateTimeExtension on DateTime {
  static const List<String> _weekdayShortNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];
  static const List<String> _monthShortNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  DateTime get startOfDay => DateTime(year, month, day);
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
  DateTime get startOfWeek => startOfDay.subtract(Duration(days: weekday - 1));
  DateTime get endOfWeek => startOfWeek.add(const Duration(days: 6));

  bool get isToday => isSameDateAs(DateTime.now());
  bool get isInPastDay => startOfDay.isBefore(DateTime.now().startOfDay);
  bool get isInFutureDay => startOfDay.isAfter(DateTime.now().startOfDay);

  bool isSameDateAs(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  String get weekdayShort => _weekdayShortNames[weekday - 1];
  String get monthShort => _monthShortNames[month - 1];
  String get weekId {
    final monday = startOfWeek;
    final monthString = monday.month.toString().padLeft(2, '0');
    final dayString = monday.day.toString().padLeft(2, '0');
    return '${monday.year}-$monthString-$dayString';
  }

  String get ordinalDay {
    final remainderTen = day % 10;
    final remainderHundred = day % 100;

    if (remainderTen == 1 && remainderHundred != 11) {
      return '${day}st';
    }
    if (remainderTen == 2 && remainderHundred != 12) {
      return '${day}nd';
    }
    if (remainderTen == 3 && remainderHundred != 13) {
      return '${day}rd';
    }

    return '${day}th';
  }

  String get ordinalFormat => '$weekdayShort, $monthShort $ordinalDay';
}
