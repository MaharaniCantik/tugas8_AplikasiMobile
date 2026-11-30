# 📱 Tugas 8 - Flutter Notification App

Aplikasi mobile berbasis Flutter yang mengimplementasikan fitur push notification menggunakan Firebase Cloud Messaging (FCM) dengan backend Python.

Project ini dibuat untuk mengimplementasikan dan menguji sistem pengiriman notifikasi dari backend ke aplikasi Flutter.

## 🛠️ Technologies Used

- **Flutter & Dart** – Pengembangan aplikasi mobile.
- **Python** – Backend untuk mendukung proses pengiriman notifikasi.
- **Firebase Cloud Messaging (FCM)** – Layanan push notification.
- **Firebase** – Infrastruktur layanan notifikasi.
- **Postman** – Pengujian awal pengiriman notifikasi melalui API.

## ✨ Features

- Menampilkan push notification pada aplikasi.
- Menampilkan detail notifikasi.
- Menampilkan informasi berdasarkan payload notifikasi.
- Mendukung berbagai kategori notifikasi, seperti tugas, pengumuman, dan keranjang.
- Integrasi aplikasi Flutter dengan Firebase Cloud Messaging.
- Pengiriman dan pengujian notifikasi melalui backend.

## 🔄 System Workflow

1. Backend Python digunakan untuk menangani proses pengiriman notifikasi.
2. Postman digunakan untuk melakukan pengujian awal pengiriman notifikasi melalui API.
3. Firebase Cloud Messaging digunakan sebagai layanan pengiriman push notification.
4. Aplikasi Flutter menerima notifikasi melalui Firebase.
5. Pengguna dapat membuka notifikasi untuk melihat detail informasi sesuai payload yang diterima.

## 📸 Application Screenshots

### 1. Notification Dashboard

![Notification Dashboard](screenshoots/notif_dashboard.jpeg)

### 2. Notification Dashboard (Alternative)

![Notification Dashboard 2](screenshoots/notif_dashboard2.jpeg)

### 3. Notification

![Notification](screenshoots/notif1.jpeg)

### 4. Detail Notification - Keranjang

![Detail Keranjang](screenshoots/detailnotif_keranjang.jpeg)

### 5. Detail Notification - Pengumuman

![Detail Pengumuman](screenshoots/detailnotif_pengumuman.jpeg)

### 6. Detail Notification - Tugas

![Detail Tugas](screenshoots/detailnotif-tugas.jpeg)

## 🚀 Installation

Clone repository:

```bash
git clone https://github.com/Maharanicantik/https://github.com/MaharaniCantik/tugas8_AplikasiMobile/tree/latihan
```

Masuk ke direktori project:

```bash
cd tugas_8
```

Install dependencies:

```bash
flutter pub get
```

Jalankan aplikasi:

```bash
flutter run
```

## 🧪 Notification Testing

Pengujian awal pengiriman notifikasi dilakukan menggunakan Postman untuk memastikan proses pengiriman notifikasi melalui Firebase Cloud Messaging berjalan dengan baik sebelum diintegrasikan dengan aplikasi Flutter.

## 👨‍💻 Developer

**Maharani**

Software Engineering Student

---

_Developed with Flutter, Python, and Firebase._
