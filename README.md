# Profil Mahasiswa

Aplikasi single page untuk menampilkan profil pribadi mahasiswa: foto, nama, NIM, jurusan, kontak, hobi, dan skill. Dibuat dengan Flutter untuk **Android** dan **Web**.

## Screenshot

<p align="center">
  <img src="main.png" alt="Tampilan aplikasi Profil Mahasiswa" width="380">
</p>

## Fitur

- Kartu profil dengan banner, foto bulat yang menumpuk di atas banner (`Stack`), nama, NIM, jurusan, dan status.
- **Data diri dan kontak** sebagai daftar kartu. Ketuk NIM, email, telepon, atau GitHub untuk menyalinnya ke papan klip.
- **Hobi** sebagai daftar kartu horizontal. Bisa ditambah lewat dialog (dengan validasi kosong dan duplikat) dan dihapus, lengkap dengan "Urungkan".
- **Skill** dalam kisi yang bisa disaring per kategori (Backend, Frontend, Mobile, Database).
- **Mode terang dan gelap** dengan tombol di pojok kartu profil (default mengikuti pengaturan perangkat).
- Latar bergaris kontur lereng (digambar dengan `CustomPainter`, `lib/widgets/latar_kontur.dart`) yang menyesuaikan mode terang dan gelap.
- Responsif: satu kolom di layar sempit, dua kolom (profil di kiri, isi di kanan) mulai lebar 900 px.

## Struktur proyek

```
lib/
├── main.dart               entry point, ThemeData global, ganti tema (setState)
├── models/
│   ├── profile.dart        class Profile + enum StatusMahasiswa (fungsi: inisial, ringkasan, skillMenurut, tambahHobi, hapusHobi)
│   ├── skill.dart          class Skill + enum KategoriSkill
│   └── data_profil.dart    isi data profil (ubah di sini)
├── pages/
│   └── profil_page.dart    halaman profil (StatefulWidget)
└── widgets/
    ├── profile_header.dart     banner, foto, nama, status
    ├── info_card.dart          InfoCard (Card + ListTile) dan InfoItem
    ├── skill_item.dart         SkillItem
    ├── hobby_item.dart         HobbyItem
    ├── latar_kontur.dart       latar garis kontur
    ├── section_header.dart     judul bagian
    └── tambah_hobi_dialog.dart dialog tambah hobi
```

Widget yang dipakai: `Stack`, `Text`, `Image`, `Icon`, `Row`, `Column`, `Container`, `Card`, `ListTile`, `ListView.builder` (data diri, kontak, dan hobi horizontal), `GridView.builder` (skill), serta widget kustom di atas.

## Teknologi

- [Flutter](https://flutter.dev/) 3.47 (stable), Dart 3.13, Material 3
- Package eksternal: [`google_fonts`](https://pub.dev/packages/google_fonts) dengan font **Be Vietnam Pro**. Berkas font sudah disertakan di `assets/google_fonts/`, jadi tampil sama tanpa internet.
- Palet: teal (primary), amber (secondary), latar biru-kehijauan pucat (terang) atau biru-hitam (gelap).

## Mengganti isi profil

- Data (nama, NIM, kontak, hobi, skill): `lib/models/data_profil.dart`.
- Foto: simpan sebagai `assets/foto.jpg`. Bila berkas belum ada, aplikasi menampilkan avatar inisial.
- Nomor telepon di `data_profil.dart` masih nomor contoh (`0812-0000-0000`); ganti dengan nomor sebenarnya.

## Menjalankan

```bash
flutter pub get
flutter run -d chrome      # web
flutter run                # Android (perangkat atau emulator terhubung)
flutter test               # model dan interaksi dasar
flutter build apk          # APK
flutter build web          # build web di build/web
```
