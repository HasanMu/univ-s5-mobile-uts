import 'skill.dart';

enum StatusMahasiswa {
  aktif('Aktif'),
  cuti('Cuti'),
  lulus('Lulus');

  const StatusMahasiswa(this.label);

  final String label;
}

class Profile {
  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.hobi,
    required this.skill,
    required this.status,
    this.kampus = '',
    this.kelas = '',
    this.github = '',
  });

  final String nama;
  final String nim;
  final String jurusan;
  final String email;
  final String telepon;
  final List<String> hobi;
  final List<Skill> skill;
  final StatusMahasiswa status;
  final String kampus;
  final String kelas;
  final String github;

  /// Dua huruf awal untuk avatar cadangan, mis. "Hasan Sholeh" menjadi "HS".
  String get inisial {
    final kata = nama.trim().split(RegExp(r'\s+'));
    if (kata.length == 1) return kata.first.substring(0, 1).toUpperCase();
    return (kata.first[0] + kata.last[0]).toUpperCase();
  }

  /// Kalimat ringkas untuk ditampilkan di bawah nama.
  String ringkasan() =>
      'Mahasiswa $jurusan, status ${status.label.toLowerCase()}. '
      '${skill.length} skill dan ${hobi.length} hobi.';

  /// Skill menurut kategori; `null` berarti semua kategori.
  List<Skill> skillMenurut(KategoriSkill? kategori) => kategori == null
      ? skill
      : skill.where((s) => s.kategori == kategori).toList();

  bool punyaHobi(String nama) =>
      hobi.any((h) => h.toLowerCase() == nama.trim().toLowerCase());

  /// Menambah hobi; mengembalikan false bila kosong atau sudah ada.
  bool tambahHobi(String nama) {
    final bersih = nama.trim();
    if (bersih.isEmpty || punyaHobi(bersih)) return false;
    hobi.add(bersih);
    return true;
  }

  /// Menghapus hobi dan mengembalikan posisi lamanya (untuk "Urungkan"), atau -1.
  int hapusHobi(String nama) {
    final i = hobi.indexOf(nama);
    if (i >= 0) hobi.removeAt(i);
    return i;
  }

  void sisipkanHobi(int posisi, String nama) =>
      hobi.insert(posisi.clamp(0, hobi.length), nama);
}
