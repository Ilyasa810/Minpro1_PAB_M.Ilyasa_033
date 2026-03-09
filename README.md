# ⚽ Football Team Catalog App
### Mini Project 1 - Praktikum Pemrograman Aplikasi Bergerak

---

## 👤 Identitas Mahasiswa

|**Nama :** MUHAMMAD ILYASA' 'IZZUDDIN|
|-------------|
|**NIM :** 2409116033|  
|**Kelas:** Sistem Informasi A '2024|


---

## 📖 Deskripsi Aplikasi

Football Team Catalog App adalah aplikasi mobile berbasis **Flutter** yang digunakan untuk menyimpan dan mengelola data tim sepakbola dalam bentuk katalog sederhana.

Aplikasi ini memungkinkan pengguna untuk:

- Menambahkan data tim
- Melihat daftar tim
- Mengubah data tim
- Menghapus data tim

Aplikasi dibuat untuk memenuhi tugas **Mini Project 1 Pemrograman Aplikasi Bergerak**.

---

## ⚙️ Fitur Aplikasi

### Create (Tambah Data)
Pengguna dapat menambahkan nama tim sepakbola melalui form input.

### Read (Tampilkan Data)
Aplikasi menampilkan daftar tim sepakbola yang telah dimasukkan.

### Update (Edit Data)
Pengguna dapat mengubah data tim sepakbola yang sudah tersimpan.

### Delete (Hapus Data)
Pengguna dapat menghapus data tim sepakbola dari katalog.

---

## 📱 Navigasi Aplikasi

Aplikasi memiliki beberapa bagian utama:

- Halaman Utama (Daftar Tim)
- Halaman Tambah Tim
- Halaman Edit Tim

---

## 🧩 Widget yang Digunakan

Aplikasi ini menggunakan widget Flutter berikut:

- MaterialApp
- Scaffold
- AppBar
- Text
- TextField
- ElevatedButton
- ListView
- ListTile
- Column
- Row
- Container
- Icon
- FloatingActionButton
- Navigator

---

## 🧠 Konsep Flutter yang Digunakan

Beberapa konsep Flutter yang digunakan:

- StatelessWidget
- StatefulWidget
- setState()
- Navigasi menggunakan Navigator
- Input menggunakan TextField
- List data menggunakan ListView

---

## 📁 Struktur Project

```
MINPRO1_PAB_ILYASA_033/
│
├── lib/
│   ├── models/
│   │   └── team.dart
│   │
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── team_detail_page.dart
│   │   └── team_form_page.dart
│   │
│   ├── providers/
│   │   └── team_provider.dart
│   │
│   └── main.dart
```

---

## 🚀 Cara Menjalankan Project

Clone repository:

```dart
git clone https://github.com/Ilyasa810/Minpro1_PAB_M.Ilyasa_033.git
```

Masuk ke folder project:

```dart
cd Minpro1_PAB_M.Ilyasa_033
```

Install dependencies:

```dart
flutter pub get
```

Jalankan aplikasi:

```dart
flutter run -d chrome
```

---

## 💻 Teknologi yang Digunakan

- Flutter
- Dart
- Visual Studio Code
- GitHub

---

## 📷 Tampilan UI Aplikasi

| 🏠 Halaman Home |
|-------------|
|Menampilkan halaman utama dari aplikasi|
|<img width="960" height="540" alt="{B914A871-9F01-44E9-962F-AF0E87C12C3C}" src="https://github.com/user-attachments/assets/b96c8223-2893-4c3e-b67e-b476f64b0e2e" />|


---

|➕ Halaman Tambah Tim|
|-------------|
|Digunakan untuk menambahkan data tim baru.|
|<img width="960" height="540" alt="{326FD5A7-5437-4137-AF74-E499BBDD293F}" src="https://github.com/user-attachments/assets/b304f466-1363-4641-b6b4-a073a98f82b9" />|

---

|📄 Halaman Detail Tim|
|-------------|
|Menampilkan detail informasi tim sepakbola.|
|<img width="960" height="540" alt="{B9DD55DD-9073-4903-8EB2-753F7F06BBD7}" src="https://github.com/user-attachments/assets/1ee52580-26b2-4e30-9dca-32f310766fc3" />
|

---

|✏ Halaman Edit Tim|
|-------------|
|Digunakan untuk mengubah data tim.|
|<img width="960" height="540" alt="{DA3884B0-382C-4FE6-99F4-5247568F6763}" src="https://github.com/user-attachments/assets/8830d98d-e599-4766-ad94-38816de176da" />|
