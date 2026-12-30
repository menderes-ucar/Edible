import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

import 'features/notifications/data/notification_service.dart';
import 'firebase_options.dart';

import 'core/bootstrap/app_runtime_guard.dart';
import 'core/bootstrap/edible_bootstrap_root.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Never let optional services hold the first frame.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    ).timeout(const Duration(seconds: 4));
    FirebaseMessaging.onBackgroundMessage(
      edibleFirebaseMessagingBackgroundHandler,
    );
  } catch (error) {
    debugPrint('[BOOT] Firebase unavailable: $error');
  }
  AppRuntimeGuard.install();
  runApp(const EdibleBootstrapRoot());
}
