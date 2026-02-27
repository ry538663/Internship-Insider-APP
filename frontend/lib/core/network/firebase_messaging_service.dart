// NOTE: To make this fully functional, run `flutter pub add firebase_core firebase_messaging` 
// and `dart pub global activate flutterfire_cli` -> `flutterfire configure`.

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

// Background handler needs to be top level function
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("Handling a background message: ${message.messageId}");
}

class FirebaseMessagingService {
  late final FirebaseMessaging _messaging;

  Future<void> initialize() async {
    // Initialize standard core
    // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    
    _messaging = FirebaseMessaging.instance;

    // Request permissions for iOS
    NotificationSettings settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      debugPrint('User granted FDM permission');
    }

    // Set background callback
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Get FCM registration token
    final token = await _messaging.getToken();
    debugPrint("Firebase Messaging Token: $token");
    // TODO: Send this token to Django backend (FCMDevice register)
    
    // Listen to foreground notifications
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Got a notification whilst in the foreground!');
      debugPrint('Message data: ${message.data}');

      if (message.notification != null) {
        debugPrint('Message also contained a notification: ${message.notification}');
      }
    });
  }
}
