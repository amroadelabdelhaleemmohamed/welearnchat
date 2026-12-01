import '../generated/protocol.dart';

/// In-memory sliding window limiter.
///
/// A single server instance is enough for the pilot. When the backend is
/// scaled to several instances, move this to Redis.
abstract final class RateLimiter {
  static final Map<String, List<DateTime>> _hits = {};

  /// Throws when [key] exceeded [maxHits] inside [window].
  static void check(
    String key, {
    required int maxHits,
    required Duration window,
  }) {
    final now = DateTime.now().toUtc();
    final hits = _hits.putIfAbsent(key, () => <DateTime>[]);
    hits.removeWhere((t) => now.difference(t) > window);
    if (hits.length >= maxHits) {
      throw AppException(
        code: 'rate_limited',
        details: 'Try again in ${window.inSeconds} seconds.',
      );
    }
    hits.add(now);
  }

  /// Blocks identical consecutive content briefly, to stop double taps.
  static final Map<String, String> _lastContent = {};

  static void checkDuplicate(String key, String content, Duration window) {
    final signature = '$key|$content';
    final now = DateTime.now().toUtc();
    final last = _lastContent[signature];
    if (last != null && now.difference(DateTime.parse(last)) <= window) {
      throw AppException(code: 'rate_limited', details: 'Duplicate message.');
    }
    _lastContent[signature] = now.toIso8601String();
  }
}
