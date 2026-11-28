# Profil Mahasiswa

Aplikasi single page untuk menampilkan profil pribadi mahasiswa: foto, nama, NIM, jurusan, kontak, hobi, dan skill. Dibuat dengan Flutter untuk **Android** dan **Web**.

## Screenshot

<table align="center">
  <tr>
    <td align="center"><img src="main.png" alt="Kartu profil dengan foto, nama, NIM, dan status" width="210"></td>
    <td align="center"><img src="main-2.png" alt="Data diri, kontak, dan awal bagian hobi" width="210"></td>
    <td align="center"><img src="main-3.png" alt="Hobi dan skill dengan penyaring kategori" width="210"></td>
    <td align="center"><img src="main-4.png" alt="Kisi skill sampai bagian bawah halaman" width="210"></td>
  </tr>
  <tr>
    <td align="center"><sub>Kartu profil</sub></td>
    <td align="center"><sub>Data diri dan kontak</sub></td>
    <td align="center"><sub>Hobi dan penyaring skill</sub></td>
    <td align="center"><sub>Kisi skill</sub></td>
  </tr>
</table>

## Fitur

- Kartu profil dengan banner, foto bulat yang menumpuk di atas banner (`Stack`), nama, NIM, jurusan, dan status.
- **Data diri dan kontak** sebagai daftar kartu. Ketuk NIM, email, telepon, atau GitHub untuk menyalinnya ke papan klip.
- **Hobi** sebagai daftar kartu horizontal. Bisa ditambah lewat dialog (dengan validasi kosong dan duplikat) dan dihapus, lengkap dengan "Urungkan". Daftarnya dikelola `HobiCubit` (flutter_bloc).
- **Skill** dalam kisi yang bisa disaring per kategori (Backend, Frontend, Mobile, Database).
- **Mode terang dan gelap** dengan tombol di pojok kartu profil (default mengikuti pengaturan perangkat).
- Latar bergaris kontur lereng (digambar dengan `CustomPainter`, `lib/widgets/latar_kontur.dart`) yang menyesuaikan mode terang dan gelap.
- Responsif: satu kolom di layar sempit, dua kolom (profil di kiri, isi di kanan) mulai lebar 900 px.

## Struktur proyek

```
lib/
├── main.dart               entry point, ThemeData global, ganti tema (setState)
├── cubit/
│   └── hobi_cubit.dart     HobiCubit: state daftar hobi (tambah, hapus, urungkan)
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
- Package eksternal: [`flutter_bloc`](https://pub.dev/packages/flutter_bloc) (Cubit untuk daftar hobi) dan [`google_fonts`](https://pub.dev/packages/google_fonts) dengan font **Be Vietnam Pro**. Berkas font sudah disertakan di `assets/google_fonts/`, jadi tampil sama tanpa internet.
- Palet: teal (primary), amber (secondary), latar biru-kehijauan pucat (terang) atau biru-hitam (gelap).

## Mengganti isi profil

- Data (nama, NIM, kontak, hobi, skill): `lib/models/data_profil.dart`.
- Foto: simpan sebagai `assets/foto.jpg`. Bila berkas belum ada, aplikasi menampilkan avatar inisial.

## Menjalankan

```bash
flutter pub get
flutter run -d chrome      # web
flutter run                # Android (perangkat atau emulator terhubung)
flutter test               # model dan interaksi dasar
flutter build apk          # APK
flutter build web          # build web di build/web
```
