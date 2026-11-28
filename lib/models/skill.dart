import 'package:flutter/material.dart';

/// Kelompok teknologi, dipakai untuk ikon, warna, dan penyaring skill.
enum KategoriSkill {
  backend('Backend', Icons.dns_outlined),
  frontend('Frontend', Icons.web_outlined),
  mobile('Mobile', Icons.smartphone_outlined),
  database('Database', Icons.storage_outlined);

  const KategoriSkill(this.label, this.ikon);

  final String label;
  final IconData ikon;
}

class Skill {
  const Skill(this.nama, this.kategori);

  final String nama;
  final KategoriSkill kategori;
}
