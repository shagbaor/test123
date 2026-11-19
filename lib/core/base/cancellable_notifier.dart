import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

mixin CancellableNotifier<T> on StateNotifier<T> {
  CancelToken _cancelToken = CancelToken();

  CancelToken get cancelToken => _cancelToken;

  void cancelOngoingRequests([String reason = 'Cancelled by notifier']) {
    if (!_cancelToken.isCancelled) {
      _cancelToken.cancel(reason);
    }
  }

  void resetCancelToken([String reason = 'Reset']) {
    cancelOngoingRequests(reason);
    _cancelToken = CancelToken();
  }

  @override
  void dispose() {
    cancelOngoingRequests('Notifier disposed');
    super.dispose();
  }
}
