import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:vorapicks/core/errors/session_expired_exception.dart';
import 'package:vorapicks/core/services/session/session_manager.dart';
import 'package:vorapicks/core/services/session/session_status.dart';

/// Concrete [SessionManager] implementation using a shared [Completer].
///
/// All concurrent callers of [ready] await the **same** [Future], ensuring:
/// - No duplicate refresh triggers.
/// - All queued requests resolve together.
/// - Thread-safe / race-condition–safe by design.
@LazySingleton(as: SessionManager)
class SessionManagerImpl implements SessionManager {
  SessionManagerImpl() : _completer = Completer<void>();

  Completer<void> _completer;
  SessionStatus _status = SessionStatus.bootstrapping;

  @override
  SessionStatus get status => _status;

  @override
  Future<void> get ready {
    if (_status == SessionStatus.ready) {
      return Future<void>.value();
    }
    return _completer.future;
  }

  @override
  void markReady() {
    if (_status != SessionStatus.bootstrapping) return;
    _status = SessionStatus.ready;
    if (!_completer.isCompleted) {
      _completer.complete();
    }
  }

  @override
  void markInvalid() {
    if (_status != SessionStatus.bootstrapping) return;
    _status = SessionStatus.invalid;
    if (!_completer.isCompleted) {
      _completer.completeError(SessionExpiredException());
    }
  }

  @override
  void reset() {
    _status = SessionStatus.bootstrapping;
    _completer = Completer<void>();
  }
}
