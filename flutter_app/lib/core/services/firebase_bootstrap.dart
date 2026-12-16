import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Initialises Firebase defensively.
///
/// The repository ships without `google-services.json` (it belongs to the
/// developer's own Firebase project), so the app must still start and explain
/// itself instead of crashing. Every Firebase-backed data source checks
/// [isReady] first.
class FirebaseBootstrap {
  const FirebaseBootstrap._();

  static bool _isReady = false;

  static bool get isReady => _isReady;

  static Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      _isReady = true;
    } on Object catch (error, stackTrace) {
      _isReady = false;
      debugPrint('Firebase is not configured: $error');
      debugPrintStack(stackTrace: stackTrace);
    }
  }
}
