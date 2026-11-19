class PageMeta {
  const PageMeta({required this.page, required this.totalPages});

  final int page;
  final int totalPages;

  bool get hasMore => page < totalPages;
  int get nextPage => page + 1;
}
