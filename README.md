# Aplikasi Mahasiswa (Flutter + Firebase Firestore)

CRUD data mahasiswa (tambah, lihat, edit, hapus, cari, detail) sesuai modul praktikum.
Build APK dilakukan di GitHub Actions, jadi **tidak perlu Android Studio / emulator**.

## Langkah 1: Siapkan Firebase
1. Buka https://console.firebase.google.com -> **Add project** -> nama `mahasiswa-app`.
2. Klik ikon **Android**, package name: `com.example.mahasiswa_app`, lalu **Register app**.
3. Download `google-services.json` (hanya dipakai untuk melihat nilainya, file ini tidak perlu dimasukkan ke project).
4. Menu **Build -> Firestore Database -> Create database** (pilih mode test, lokasi bebas).
5. Tab **Rules**, tempel isi file `firestore.rules`, klik **Publish**.

## Langkah 2: Isi `lib/firebase_options.dart`
Buka `google-services.json` di Notepad, salin nilainya:

| Field di firebase_options.dart | Letak di google-services.json |
|---|---|
| `apiKey` | `client[0].api_key[0].current_key` |
| `appId` | `client[0].client_info.mobilesdk_app_id` |
| `messagingSenderId` | `project_info.project_number` |
| `projectId` | `project_info.project_id` |
| `storageBucket` | `project_info.storage_bucket` |

Ganti semua teks `ISI_...` dengan nilai tersebut (tetap dalam tanda kutip).

## Langkah 3: Build APK lewat GitHub
1. Buat repository baru di GitHub, upload seluruh isi folder ini (pastikan folder `.github` ikut terupload).
2. Buka tab **Actions** -> workflow **Build APK** -> tunggu hijau (sekitar 5-10 menit). Kalau belum jalan, klik **Run workflow**.
3. Buka run yang sukses, download **mahasiswa-app-apk** di bagian *Artifacts*, extract, dan kirim `app-release.apk` ke HP untuk di-install.

## Kalau mau build di laptop sendiri (opsional)
```
flutter create --org com.example --project-name mahasiswa_app --platforms=android ../gen
cp -r ../gen/android ./android      # Windows: salin folder android manual
python tools/patch_android.py
flutter pub get
flutter build apk --release
```

## Struktur
```
lib/
  main.dart
  firebase_options.dart
  models/mahasiswa.dart
  services/mahasiswa_service.dart
  screens/home_screen.dart | form_screen.dart | detail_screen.dart
```

## Catatan
- Rules `allow read, write: if true` hanya untuk latihan, jangan dipakai di aplikasi sungguhan.
- Data yang dibuat manual di console harus punya field `createdAt` (timestamp) supaya muncul di daftar.

## Login Google (modul lanjutan)
1. Firebase Console -> Authentication -> Get started -> Sign-in method -> Google -> Enable, isi email support, Save.
2. Project settings -> Your apps -> Add fingerprint, isi SHA-1 dan SHA-256 dari keystore/debug.keystore:
   - SHA-1: 5B:DF:1D:32:C5:39:11:15:8A:BE:EA:16:61:7C:0A:50:12:EA:94:0B
   - SHA-256: 7E:1F:2E:98:2C:CE:F0:36:B8:89:F5:B1:67:F2:99:F1:89:66:53:0C:D1:2C:2A:F1:C6:58:A9:63:64:9E:12:F2
3. Firestore -> Rules: tempel isi firestore.rules, Publish.
4. Push ke GitHub, tunggu build, install APK.
Kalau login gagal karena idToken null, isi googleServerClientId di lib/firebase_options.dart
(Web client ID di Authentication -> Sign-in method -> Google -> Web SDK configuration).
