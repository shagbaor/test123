extension StringExtension on String {
  bool get isBlank => trim().isEmpty;
  bool get isNotBlank => !isBlank;

  String get capitalize {
    if (isBlank) {
      return this;
    }

    final normalized = trim();
    return '${normalized[0].toUpperCase()}${normalized.substring(1)}';
  }

  String get titleCase {
    if (isBlank) {
      return '';
    }

    return trim()
        .split(RegExp(r'[\s_\-]+'))
        .where((word) => word.isNotEmpty)
        .map((word) => word.capitalize)
        .join(' ');
  }

  String get initials {
    if (isBlank) {
      return '';
    }

    final words = trim()
        .split(RegExp(r'[\s_\-]+'))
        .where((word) => word.isNotEmpty)
        .toList();

    if (words.isEmpty) {
      return '';
    }

    if (words.length == 1) {
      final word = words.first;
      return word.substring(0, word.length >= 2 ? 2 : 1).toUpperCase();
    }

    return '${words.first[0]}${words.last[0]}'.toUpperCase();
  }

  String get snakeCase {
    return trim()
        .replaceAllMapped(
          RegExp('([a-z0-9])([A-Z])'),
          (match) => '${match.group(1)}_${match.group(2)}',
        )
        .toLowerCase()
        .replaceAll(RegExp('[^a-z0-9]+'), '_')
        .replaceAll(RegExp('_+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
  }

  String get kebabCase => snakeCase.replaceAll('_', '-');

  String? get nullIfBlank => isBlank ? null : this;

  String get toCurrencySymbol {
    return switch (this) {
      'NGN' => '₦',
      'USD' => r'$',
      _ => this,
    };
  }
}
