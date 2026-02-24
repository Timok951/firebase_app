// Generated file. Do not edit.

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDy22aeNY-ASBV51uxOc53LyfMF5MJ4IUQ',
    appId: '1:410070022744:web:54e70c6bef8c5df3ae282d',
    messagingSenderId: '410070022744',
    projectId: 'postsw-fc648',
    storageBucket: 'postsw-fc648.firebasestorage.app',
    authDomain: "postsw-fc648.firebaseapp.com",
    measurementId: "G-2WKF2LX3TF"
  );
}