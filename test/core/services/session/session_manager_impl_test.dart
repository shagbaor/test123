import 'package:flutter_test/flutter_test.dart';
import 'package:vorapicks/core/errors/session_expired_exception.dart';
import 'package:vorapicks/core/services/session/session_manager_impl.dart';
import 'package:vorapicks/core/services/session/session_status.dart';

void main() {
  late SessionManagerImpl sessionManager;

  setUp(() {
    sessionManager = SessionManagerImpl();
  });

  group('SessionManagerImpl', () {
    test('initial status is bootstrapping', () {
      expect(sessionManager.status, SessionStatus.bootstrapping);
    });

    test('markReady completes waiting listeners', () async {
      final waiting = sessionManager.ready;
      sessionManager.markReady();
      await expectLater(waiting, completes);
      expect(sessionManager.status, SessionStatus.ready);
    });

    test('markInvalid fails waiting listeners', () async {
      final waiting = sessionManager.ready;
      sessionManager.markInvalid();
      await expectLater(waiting, throwsA(isA<SessionExpiredException>()));
      expect(sessionManager.status, SessionStatus.invalid);
    });

    test('multiple listeners resolve together', () async {
      final futures = [
        sessionManager.ready,
        sessionManager.ready,
        sessionManager.ready,
      ];
      sessionManager.markReady();
      await expectLater(Future.wait(futures), completes);
    });

    test('markInvalid is safe without listeners', () {
      sessionManager.markInvalid();
      expect(sessionManager.status, SessionStatus.invalid);
    });

    test('reset clears invalid session', () async {
      sessionManager
        ..markInvalid()
        ..reset();
      expect(sessionManager.status, SessionStatus.bootstrapping);
      final waiting = sessionManager.ready;
      sessionManager.markReady();
      await expectLater(waiting, completes);
    });
  });
}
