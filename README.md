<div align="center">
  <img src="assets/vbanner.jpg" alt="Versify Music Banner" width="100%" />

  <h1>Versify</h1>
  <p><strong>Ad-free, high-efficiency Android music streaming with offline caching, synced Jam rooms, Spotify playlist importing, and hands-free "Hey Versify" wake-word control.</strong></p>

  <p>
    <a href="https://github.com/futureme43/versify-music-/releases/latest">
      <img src="https://img.shields.io/github/v/release/futureme43/versify-music-?style=for-the-badge&color=990000&labelColor=020611" alt="Latest Release" />
    </a>
    <a href="https://github.com/futureme43/versify-music-/releases">
      <img src="https://img.shields.io/github/downloads/futureme43/versify-music-/total?style=for-the-badge&color=111827&labelColor=020611" alt="Total Downloads" />
    </a>
    <img src="https://img.shields.io/badge/Platform-Android%208.0%2B-111827?style=for-the-badge&labelColor=020611" alt="Android 8.0+" />
    <img src="https://img.shields.io/badge/Price-100%25%20Free-990000?style=for-the-badge&labelColor=020611" alt="100% Free" />
  </p>

  <p>
    <a href="https://github.com/futureme43/versify-music-/releases/latest"><strong>Download Latest APK</strong></a> &nbsp;|&nbsp;
    <a href="#key-features">Features</a> &nbsp;|&nbsp;
    <a href="#screenshots">Screenshots</a> &nbsp;|&nbsp;
    <a href="#installation">Installation</a> &nbsp;|&nbsp;
    <a href="CHANGELOG.md">Changelog</a>
  </p>
</div>

---

## Overview

**Versify** is a fast, distraction-free Android music client engineered for uninterrupted background playback, smart personalized discovery, and social listening—completely free with zero ads. Built around a sleek obsidian and crimson dark-mode interface, Versify combines multi-source audio resolution, native Android audio processing, offline SQLite storage, and on-device wake-word voice control into a single lightweight app.

---

## Key Features

### Audio Playback & Streaming Engine
* **Ad-Free On-Demand Streaming** — Smooth background playback with lock-screen media controls, notification transport controls, and full queue management.
* **Multi-Source Stream Resolution** — High-speed track resolution with rich album metadata, high-resolution artwork, duration tracking, and adaptive quality presets (`HIGH`, `AUTO`, `LOW`).
* **Custom Native Android Audio FX** — Hardware-accelerated native Android audio effects and customizable EQ presets tuned for headphones, car stereos, and external speakers.
* **Full-Screen Now Playing Experience** — Interactive progress scrubbing, repeat and True Shuffle modes, synced and plain lyrics, and one-tap queue or playlist actions.

### Personalized Discovery, Playlists & Cloud Sync
* **Smart Listening Personalization** — Adaptive backend recommendation logic that learns from your listening habits to surface personalized tracks, mixes, and artist recommendations.
* **Spotify CSV Playlist Importer** — Bring your existing library with you by importing playlists directly from Spotify CSV exports.
* **Custom Playlist Management** — Create, reorder, and edit custom playlists alongside your Liked Songs collection.
* **Real-Time Cloud Sync & Offline Mode** — Instant cross-session library and profile synchronization paired with local SQLite offline caching and True Offline Mode for zero-signal playback.

### Social & Group Listening
* **Jam Group Listening Sessions** — Host or join real-time synchronized listening rooms with friends using shareable session codes.
* **Instant QR Code Sharing & Scanning** — Generate a scannable QR code for your Jam session or scan a friend's screen with the built-in camera scanner to join in seconds.

### Hands-Free Voice Assistant & Driving Mode
* **On-Device Wake-Word Detection ("Hey Versify")** — Built-in neural wake-word engine powered by on-device ONNX Runtime models for instant hands-free activation without cloud audio recording.
* **Android System Assistant Integration** — Registers as an Android Voice Assistant supporting `ACTION_ASSIST` and hands-free voice commands to search, play, skip, and control music while driving or working out.

---

## Screenshots

| Home & Recommendations | Now Playing | Playlists & Library | Profile & Sync |
| :---: | :---: | :---: | :---: |
| <img src="assets/screenshots/vhome.jpg" width="200" alt="Versify Home Screen" /> | <img src="assets/screenshots/vplayer.jpg" width="200" alt="Versify Now Playing" /> | <img src="assets/screenshots/vplaylist.jpg" width="200" alt="Versify Playlists" /> | <img src="assets/screenshots/vprofile.jpg" width="200" alt="Versify Profile" /> |

---

## Installation

1. Open the **[Latest Release](https://github.com/futureme43/versify-music-/releases/latest)** page on your Android phone.
2. Under **Assets**, tap `versify-v1.0.0.apk` to download the installer.
3. Open the downloaded `.apk` file from your browser downloads or file manager.
4. When prompted by Android, tap **Settings** and enable **Allow from this source** for your browser or file manager.
5. Tap **Install** and open **Versify**.

### In-App Updates
Versify automatically checks for major updates on launch. When a new version is released, the app notifies you directly and installs the updated APK over your existing version while keeping your local downloads and playlists intact.

---

## Troubleshooting & Setup Tips

* **Keep Playback Active in the Background:** Go to Android **Settings > Apps > Versify > Battery** and select **Unrestricted** so Android does not pause background audio or wake-word detection when the screen is off.
* **Enable Hands-Free "Hey Versify":** To trigger Versify from your power button or assistant gesture, open Android **Settings > Apps > Default apps > Digital assistant app** and select **Versify**.
* **App Not Installed Error:** If you previously installed an early test/debug build, uninstall it first before installing an official release APK.

---

## Feedback & Bug Reports

Have a feature idea or found an issue on your device? Submit a report in the **[Issues](https://github.com/futureme43/versify-music-/issues)** tab using the bug report or feature request template.
