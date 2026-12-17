import 'package:flutter/material.dart';

import 'app.dart';
import 'core/services/firebase_bootstrap.dart';
import 'injection.dart';

/// Entry point.
///
/// Firebase is initialised defensively: when `google-services.json` is missing
/// the app still starts, browsing works, and the account screens explain what
/// is missing instead of crashing.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseBootstrap.initialize();
  await configureDependencies();
  runApp(const StreetBiteApp());
}
