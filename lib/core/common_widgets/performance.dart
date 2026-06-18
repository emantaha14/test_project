import 'dart:developer' as developer;

/// A simple utility class to measure performance across different parts of the code
class PerformanceTimer {
  static final Map<String, Stopwatch> _timers = {};

  /// Start timing a specific operation
  static void start(String operationName) {
    final stopwatch = Stopwatch()..start();
    _timers[operationName] = stopwatch;
  }

  /// End timing for an operation and log the elapsed time
  static Duration end(String operationName) {
    final stopwatch = _timers[operationName];
    if (stopwatch == null) {
      developer.log('Timer for "$operationName" was never started', name: 'PERFORMANCE');
      return Duration.zero;
    }

    stopwatch.stop();
    final elapsed = stopwatch.elapsed;

    developer.log('$operationName completed in ${elapsed.inMilliseconds}ms', name: 'PERFORMANCE');
    _timers.remove(operationName);

    return elapsed;
  }

  /// Measure and log the execution time of a function
  static Future<T> measure<T>(String operationName, Future<T> Function() operation) async {
    start(operationName);
    try {
      final result = await operation();
      end(operationName);
      return result;
    } catch (e) {
      end(operationName);
      rethrow;
    }
  }
}