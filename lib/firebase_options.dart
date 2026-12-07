import 'package:firebase_core/firebase_core.dart';

/// Konfigurasi Firebase (diambil dari google-services.json).
class DefaultFirebaseOptions {
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAfejO_CqO0dref3XE7BbOwF2IP6Hmk10k',
    appId: '1:560497456300:android:7f3b064df41fa3595bdb09',
    messagingSenderId: '560497456300',
    projectId: 'mahasiswa-app-97951',
    storageBucket: 'mahasiswa-app-97951.firebasestorage.app',
  );

  /// OPSIONAL. Web client ID dari Firebase:
  /// Authentication > Sign-in method > Google > Web SDK configuration.
  /// Biarkan kosong dulu; isi hanya kalau login Google gagal (idToken null).
  static const String googleServerClientId = '';

  static bool get isConfigured =>
      !android.apiKey.startsWith('ISI_') && !android.appId.startsWith('ISI_');
}
