import 'package:vorapicks/core/errors/session_expired_exception.dart'
    show SessionExpiredException;
import 'package:vorapicks/core/services/api/session_barrier_interceptor.dart';
import 'package:vorapicks/core/services/session/session_status.dart';

/// Abstraction over session lifecycle for network-level gating.
///
/// The [SessionBarrierInterceptor] depends on this interface to decide
/// whether to queue, pass, or reject outgoing HTTP requests.
abstract class SessionManager {
  /// The current session status.
  SessionStatus get status;

  /// A [Future] that completes when the session exits [SessionStatus.bootstrapping].
  ///
  /// - Completes normally when [markReady] is called.
  /// - Completes with [SessionExpiredException] when [markInvalid] is called.
  /// - If status is already [SessionStatus.ready], returns a completed future.
  Future<void> get ready;

  /// Marks the session as ready (refresh succeeded).
  ///
  /// All pending [ready] futures will complete normally.
  void markReady();

  /// Marks the session as invalid (refresh failed).
  ///
  /// All pending [ready] futures will complete with [SessionExpiredException].
  void markInvalid();

  /// Resets the session back to [SessionStatus.bootstrapping].
  ///
  /// Creates a fresh [Future] for the next bootstrapping cycle.
  void reset();
}
