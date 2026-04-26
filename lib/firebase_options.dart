import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyB49ftN1EBV7RsEhGfJ1dz0DanPhktU1BY',
    appId: '1:127763969779:web:2ba0fe2bdc5a73425d6986', // Обновлено
    messagingSenderId: '127763969779', // Обновлено
    projectId: 'very-d6a11',
    authDomain: 'very-d6a11.firebaseapp.com',
    storageBucket: 'very-d6a11.firebasestorage.app', // Обновлено
    measurementId: 'G-C4YZJ0JB5R',
  );
}
