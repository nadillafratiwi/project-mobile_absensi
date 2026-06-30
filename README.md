# 📚 Absensi Mahasiswa

Aplikasi **Absensi Mahasiswa** adalah aplikasi mobile berbasis **Flutter** yang digunakan untuk melakukan pencatatan kehadiran mahasiswa secara digital. Aplikasi ini memiliki fitur registrasi dan login menggunakan database lokal **SQLite**, sedangkan data absensi disimpan pada **MySQL** melalui **REST API** yang dibuat menggunakan **PHP** dan dijalankan menggunakan **XAMPP**.
Aplikasi ini dibuat sebagai proyek mata kuliah **Mobile Programming** dengan tujuan mempelajari implementasi Flutter, SQLite, REST API, serta integrasi dengan database MySQL.

---

## ✨ Fitur

- 🔐 Login & Registrasi
- 👤 Penyimpanan akun menggunakan SQLite
- 📋 Menampilkan daftar absensi
- ➕ Menambahkan data absensi
- 📅 Menampilkan tanggal dan waktu absensi
- 🌐 Terhubung dengan REST API PHP
- 💾 Penyimpanan data menggunakan MySQL
- 🔄 Refresh data otomatis

---

## 📂 Struktur Project

```
absensi_app/
│
├── lib/
│   ├── main.dart
│   ├── login.dart
│   ├── mainpage.dart
│   └── db_helper.dart
│
├── images/
│   └── absensi.jpeg
│
├── android/
├── ios/
├── pubspec.yaml
└── README.md

---

## 🌐 REST API

API dibuat menggunakan PHP.

Contoh endpoint:

```
http://localhost/app_absensi_api/catatan_absensi.php

---

## 📌 Cara Menggunakan Aplikasi

1. Registrasi akun baru.
2. Login menggunakan akun yang telah dibuat.
3. Masuk ke halaman utama.
4. Tekan tombol **+** untuk menambahkan absensi.
5. Pilih status kehadiran:
   - Hadir
   - Izin
   - Alpha
6. Isi keterangan.
7. Tekan tombol **Simpan**.
8. Data akan tersimpan ke database MySQL melalui REST API.
9. Riwayat absensi akan langsung ditampilkan pada halaman utama.

---

## 📖 Tujuan Aplikasi

Aplikasi ini dibuat sebagai implementasi pembelajaran Mobile Programming menggunakan Flutter. Selain memenuhi kebutuhan tugas perkuliahan, aplikasi ini bertujuan memberikan solusi sederhana dalam proses pencatatan kehadiran mahasiswa secara digital. Dengan adanya integrasi SQLite untuk autentikasi dan MySQL melalui REST API untuk penyimpanan data absensi, aplikasi ini mampu memberikan pengalaman penggunaan yang lebih praktis, cepat, dan terorganisir dibandingkan proses absensi manual.

---
