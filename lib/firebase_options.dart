import 'package:firebase_core/firebase_core.dart';

/// Konfigurasi Firebase project mahasiswa-app-56d3a (dari google-services.json).
class DefaultFirebaseOptions {
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDSyqfM-IXsWe9y9trho4Nm-q6-OyxnEqI',
    appId: '1:1092263872204:android:d393f79c3f5c9940632469',
    messagingSenderId: '1092263872204',
    projectId: 'mahasiswa-app-56d3a',
    storageBucket: 'mahasiswa-app-56d3a.firebasestorage.app',
  );

  /// Web client ID (client_type 3) supaya Google Sign-In mengembalikan idToken.
  static const String googleServerClientId =
      '1092263872204-013kernq64csu3ggkqc4i4oar6r082d6.apps.googleusercontent.com';

  static bool get isConfigured =>
      !android.apiKey.startsWith('ISI_') && !android.appId.startsWith('ISI_');
}
