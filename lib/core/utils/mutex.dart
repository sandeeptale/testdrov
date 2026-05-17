import 'package:synchronized/synchronized.dart';

/// A simple mutex wrapper to handle atomic concurrency safely.
class Mutex {
  final Lock _lock = Lock();

  /// Executes the given [action] within a mutual exclusion lock.
  Future<T> synchronized<T>(Future<T> Function() action) {
    return _lock.synchronized(action);
  }
}
