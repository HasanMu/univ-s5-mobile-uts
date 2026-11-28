import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:profil_mahasiswa/cubit/hobi_cubit.dart';
import 'package:profil_mahasiswa/main.dart';
import 'package:profil_mahasiswa/models/data_profil.dart';
import 'package:profil_mahasiswa/models/profile.dart';
import 'package:profil_mahasiswa/models/skill.dart';
import 'package:profil_mahasiswa/widgets/hobby_item.dart';

void main() {
  group('Profile', () {
    test('inisial dan ringkasan', () {
      final p = buatProfilSaya();
      expect(p.inisial, 'HS');
      expect(p.status, StatusMahasiswa.aktif);
      expect(p.ringkasan(), contains('12 skill'));
    });

    test('skillMenurut menyaring kategori', () {
      final p = buatProfilSaya();
      expect(p.skillMenurut(null).length, 12);
      expect(p.skillMenurut(KategoriSkill.database).map((s) => s.nama), [
        'PostgreSQL',
        'MySQL',
      ]);
    });

    test('tambahHobi menolak kosong dan duplikat, hapus bisa diurungkan', () {
      final p = buatProfilSaya();
      expect(p.tambahHobi('  '), isFalse);
      expect(p.tambahHobi('baca KOMIK'), isFalse);
      expect(p.tambahHobi('Fotografi'), isTrue);
      final posisi = p.hapusHobi('Dengar musik');
      expect(p.hobi.contains('Dengar musik'), isFalse);
      p.sisipkanHobi(posisi, 'Dengar musik');
      expect(p.hobi[posisi], 'Dengar musik');
    });
  });

  test(
    'HobiCubit mengumumkan daftar baru saat tambah, hapus, dan urungkan',
    () {
      final cubit = HobiCubit(buatProfilSaya());
      final awal = cubit.state.length;
      expect(cubit.tambah('  '), isFalse);
      expect(cubit.state.length, awal);
      expect(cubit.tambah('Fotografi'), isTrue);
      expect(cubit.state.last, 'Fotografi');
      final posisi = cubit.hapus('Dengar musik');
      expect(cubit.state.contains('Dengar musik'), isFalse);
      cubit.sisipkan(posisi, 'Dengar musik');
      expect(cubit.state[posisi], 'Dengar musik');
      cubit.close();
    },
  );

  test(
    'ikonHobi memilih ikon dari kata kunci, hobi asing memakai ikon hati',
    () {
      expect(ikonHobi('Nonton YouTube'), Icons.smart_display_rounded);
      expect(ikonHobi('Fotografi'), Icons.camera_alt_rounded);
      expect(ikonHobi('Naik gunung'), Icons.hiking_rounded);
      expect(ikonHobi('Ngopi'), Icons.local_cafe_rounded);
      expect(ikonHobi('Origami'), Icons.favorite_rounded);
    },
  );

  testWidgets('halaman profil menampilkan data dan interaksi dasar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(900, 2200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ProfilApp());
    // Font dimuat dari assets secara asinkron; tunggu agar tata letak teks stabil.
    await tester.runAsync(() => GoogleFonts.pendingFonts());
    await tester.pumpAndSettle();

    expect(find.text('Hasan Muhamad Sholeh'), findsOneWidget);
    expect(find.text('HS'), findsNothing); // foto assets/foto.jpg termuat, bukan inisial
    expect(find.text('NIM 24552011092'), findsOneWidget);
    expect(find.text('Nonton YouTube'), findsOneWidget);

    // Penyaring skill
    await tester.tap(find.text('Database (2)'));
    await tester.pumpAndSettle();
    expect(find.text('PostgreSQL'), findsOneWidget);
    expect(find.text('Laravel'), findsNothing);

    // Tambah hobi lewat dialog
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah').last);
    await tester.pumpAndSettle();
    expect(find.text('Nama hobi wajib diisi.'), findsOneWidget);
    expect(
      find.byIcon(Icons.favorite_rounded),
      findsOneWidget,
    ); // pratinjau awal
    await tester.enterText(find.byType(TextField), 'Fotografi');
    await tester.pump();
    expect(
      find.byIcon(Icons.camera_alt_rounded),
      findsOneWidget,
    ); // pratinjau berubah
    await tester.tap(find.text('Tambah').last);
    await tester.pumpAndSettle();
    expect(find.text('Fotografi'), findsOneWidget);

    // Ganti tema
    await tester.tap(find.byTooltip('Mode gelap'));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Mode terang'), findsOneWidget);
  });
}
