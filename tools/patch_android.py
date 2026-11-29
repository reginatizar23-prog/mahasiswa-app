"""Patch folder android/ hasil `flutter create` agar cocok dengan Firebase.
1. Tambah permission INTERNET di AndroidManifest utama (wajib untuk APK release).
2. Naikkan minSdk ke 23 (syarat cloud_firestore versi terbaru).
"""
import pathlib
import re
import sys

manifest = pathlib.Path("android/app/src/main/AndroidManifest.xml")
text = manifest.read_text(encoding="utf-8")
if "android.permission.INTERNET" not in text:
    text = re.sub(
        r"(<manifest[^>]*>)",
        r'\1\n    <uses-permission android:name="android.permission.INTERNET"/>',
        text,
        count=1,
    )
    manifest.write_text(text, encoding="utf-8")
    print("INTERNET permission ditambahkan")

patched = False
for name in ("build.gradle.kts", "build.gradle"):
    f = pathlib.Path("android/app") / name
    if not f.exists():
        continue
    s = f.read_text(encoding="utf-8")
    new = re.sub(
        r"minSdk(Version)?(\s*=\s*|\s+)flutter\.minSdkVersion",
        lambda m: f"minSdk{m.group(1) or ''}{m.group(2)}23",
        s,
    )
    if new != s:
        f.write_text(new, encoding="utf-8")
        print(f"minSdk diubah ke 23 di {f}")
        patched = True
if not patched:
    print("minSdk tidak diubah (sudah angka tetap)")
sys.exit(0)
