import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

mixin PaginatedScrollMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  late final ScrollController paginatedScrollController = ScrollController()
    ..addListener(_onScroll);

  double get paginationTriggerOffset => 240;

  bool get canLoadMore => true;

  bool get isLoading => false;

  bool get isLoadingMore => false;

  Future<void> loadMore();

  void _onScroll() {
    if (!mounted || !paginatedScrollController.hasClients) {
      return;
    }

    if (paginatedScrollController.position.extentAfter >
        paginationTriggerOffset) {
      return;
    }

    if (!canLoadMore || isLoading || isLoadingMore) {
      return;
    }

    unawaited(loadMore());
  }

  @override
  void dispose() {
    paginatedScrollController.dispose();
    super.dispose();
  }
}
