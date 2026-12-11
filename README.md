# Neyhra Chat — Flutter Android App

Proyek Flutter siap-build untuk membungkus website **[chat.neyhraplayground.my.id](https://chat.neyhraplayground.my.id)** menjadi aplikasi Android (`.apk`) dengan animasi halus bergaya minimalis Swiss.

## Fitur Animasi & UX
- **Animated Splash Screen**: Logo monogram geometris `N` digambar bertahap (*stroke-draw animation*), diikuti transisi teks *staggered slide-fade* dan *scale-fade exit*.
- **Smooth Progress Bar**: Garis progres tipis `2.5px` di bagian atas dengan interpolasi halus.
- **Draggable Floating Quick Dock**: Menu melayang di sisi kanan yang bisa digeser naik-turun agar tidak menutupi kolom input chat, dengan animasi *spring expand/collapse*, tombol Back/Forward, Reload berputar 360°, Home, toggle tema shell (Dark/Light), dan Open in Browser.
- **Connectivity Banner & Error View**: Notifikasi koneksi otomatis (*slide-down*) saat offline/online kembali, serta halaman error minimalis dengan tombol retry beranimasi.
- **Double-Back Exit Pill**: Navigasi riwayat WebView saat tombol Back ditekan, dan notifikasi pill halus saat akan keluar aplikasi.
- **GitHub Actions Auto-Build**: Otomatis compile file `neyhra-chat-release.apk` setiap kali push ke GitHub.

## Cara Build APK Otomatis via GitHub Actions (Paling Mudah)
1. Buat repository baru di GitHub (misalnya `neyhra-chat-apk`).
2. Ekstrak file `.zip` ini lalu push ke repository tersebut:
   ```bash
   git init
   git add .
   git commit -m "Initial Neyhra Chat Flutter app"
   git branch -M main
   git remote add origin https://github.com/nandaluxu/neyhra-chat-apk.git
   git push -u origin main
   ```
3. Buka tab **Actions** di repository GitHub kamu, tunggu workflow **Build Neyhra Chat APK** selesai (~2–3 menit).
4. Klik workflow yang selesai, lalu unduh **`neyhra-chat-apk`** di bagian **Artifacts**.

## Cara Build Lokal (Android Studio / CLI)
Pastikan Flutter SDK & Android SDK sudah terpasang:
```bash
flutter create --platforms=android --org id.my.neyhraplayground --project-name neyhra_chat .
cp android_config/AndroidManifest.xml android/app/src/main/AndroidManifest.xml
flutter pub get
dart run flutter_launcher_icons
flutter build apk --release
```
Hasil APK ada di `build/app/outputs/flutter-apk/app-release.apk`.
