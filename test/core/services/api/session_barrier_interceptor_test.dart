import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vorapicks/core/errors/session_expired_exception.dart';
import 'package:vorapicks/core/services/api/session_barrier_interceptor.dart';
import 'package:vorapicks/core/services/session/session_manager.dart';
import 'package:vorapicks/core/services/session/session_status.dart';

class FakeSessionManager implements SessionManager {
  FakeSessionManager() : _completer = Completer<void>();

  SessionStatus _status = SessionStatus.bootstrapping;
  Completer<void> _completer;

  @override
  SessionStatus get status => _status;

  @override
  Future<void> get ready {
    if (_status == SessionStatus.ready) {
      return Future<void>.value();
    }

    if (_status == SessionStatus.invalid) {
      return Future<void>.error(SessionExpiredException());
    }

    return _completer.future;
  }

  @override
  void markInvalid() {
    _status = SessionStatus.invalid;
    if (!_completer.isCompleted) {
      _completer.completeError(SessionExpiredException(), StackTrace.current);
      _completer.future.catchError((_) {});
    }
  }

  @override
  void markReady() {
    _status = SessionStatus.ready;
    if (!_completer.isCompleted) {
      _completer.complete();
    }
  }

  @override
  void reset() {
    _status = SessionStatus.bootstrapping;
    _completer = Completer<void>();
  }
}

void main() {
  late FakeSessionManager sessionManager;
  late Dio dio;

  setUp(() {
    sessionManager = FakeSessionManager();
    dio = Dio();
    dio.interceptors.add(SessionBarrierInterceptor(sessionManager, dio));
  });

  group('SessionBarrierInterceptor', () {
    test('passes through immediately when ready', () async {
      sessionManager.markReady();
      try {
        await dio.get<dynamic>('/demo');
      } on DioException catch (error) {
        expect(error.error, isNot(isA<SessionExpiredException>()));
      }
    });

    test('rejects immediately when invalid', () async {
      sessionManager.markInvalid();
      await expectLater(
        dio.get<dynamic>('/demo'),
        throwsA(isA<DioException>()),
      );
    });

    test(
      'holds requests during bootstrap and releases them together',
      () async {
        var completed = 0;
        final futures = List.generate(3, (_) {
          return dio.get<dynamic>('/demo').then((_) => completed++);
        });

        await Future<void>.delayed(const Duration(milliseconds: 50));
        expect(completed, 0);

        sessionManager.markReady();
        await Future.wait(
          futures.map((future) => future.catchError((_) => completed++)),
        );
        expect(completed, 3);
      },
    );
  });
}
