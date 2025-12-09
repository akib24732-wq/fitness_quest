import 'package:firebase_core/firebase_core.dart';

class FirebaseConfig {
  static FirebaseOptions? _cachedOptions;

  static FirebaseOptions get platformOptions {
    if (_cachedOptions != null) return _cachedOptions!;

    // These are the values from your google-services.json
    _cachedOptions = const FirebaseOptions(
      apiKey: "AIzaSyC_yQd6F_caB9ftEf-KP6gtJwsFd5_lwjU",
      appId: "1:856731486198:android:402988a39e120021fca9d7",
      messagingSenderId: "856731486198",
      projectId: "fitnessquest-bf9ca",
      storageBucket: "fitnessquest-bf9ca.firebasestorage.app",
      authDomain: "fitnessquest-bf9ca.firebaseapp.com",
    );

    return _cachedOptions!;
  }

  static Future<void> initializeFirebase() async {
    try {
      if (Firebase.apps.isEmpty) {
        const options = FirebaseOptions(
          apiKey: "AIzaSyBmbdvQfsETlJgfSEZZaydeKteOqGEgBNg",
          appId: "1:38255619900:android:39a5a394a17358d5813839",
          messagingSenderId: "38255619900",
          projectId: "fitness-f5bf2",
          storageBucket: "fitness-f5bf2.firebasestorage.app",
          authDomain: "fitness-f5bf2.firebaseapp.com",
        );
        await Firebase.initializeApp(
          options: options,
        );
        // print statement removed for production
      } else {
        // print statement removed for production
      }
    } catch (e) {
      // print statement removed for production
      // As a fallback, try with default options
      try {
        await Firebase.initializeApp();
        // print statement removed for production
      } catch (fallbackError) {
        // print statement removed for production
      }
    }
  }
}

