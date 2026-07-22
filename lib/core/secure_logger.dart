import 'package:flutter/foundation.dart';

class SecureLogger {
  static void log(String message) {
    if (kDebugMode) debugPrint('[SmartCamera] $message');
  }
}