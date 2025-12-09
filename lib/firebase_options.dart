import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    // Since we're primarily facing issues with Android, let's use a single configuration
    // regardless of platform to ensure consistency
    return const FirebaseOptions(
      apiKey: "AIzaSyBmbdvQfsETlJgfSEZZaydeKteOqGEgBNg",
      appId: "1:38255619900:android:39a5a394a17358d5813839",
      messagingSenderId: "38255619900",
      projectId: "fitness-f5bf2",
      storageBucket: "fitness-f5bf2.firebasestorage.app",
      authDomain: "fitness-f5bf2.firebaseapp.com",
    );
  }
}
