import 'package:vorapicks/core/models/page_meta.dart';

class PaginatedResult<T> {
  const PaginatedResult({required this.items, required this.meta});

  final List<T> items;
  final PageMeta meta;
}
