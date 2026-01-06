import 'dart:io';

class NetConnValidator {
  NetConnValidator._();

  /// Check for internet connection
  static Future<bool> _checkConn() async {
    const hosts = [
      '8.8.8.8', // Google DNS
      '1.1.1.1', // Cloudflare DNS
    ];

    for (final host in hosts) {
      try {
        final socket = await Socket.connect(
          host,
          53,
          timeout: const Duration(milliseconds: 2200),
        );
        socket.destroy();
        return true;
      } catch (e) {
        continue;
      }
    }
    return false;
  }

  static Stream<bool> hasConn({
    Duration checkInterval = const Duration(seconds: 3),
  }) async* {
    bool? lastKnownState;

    while (true) {
      final currentState = await _checkConn();

      if (lastKnownState == null || lastKnownState != currentState) {
        lastKnownState = currentState;
        yield currentState;
      }
      await Future.delayed(checkInterval);
    }
  }
}
