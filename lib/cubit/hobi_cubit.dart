import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/profile.dart';

/// Menyimpan daftar hobi sebagai state. Aturan (kosong, duplikat) tetap di [Profile];
/// Cubit hanya memanggilnya lalu mengumumkan daftar baru ke UI.
class HobiCubit extends Cubit<List<String>> {
  HobiCubit(this._profile) : super(List.unmodifiable(_profile.hobi));

  final Profile _profile;

  /// Mengembalikan false bila kosong atau sudah ada.
  bool tambah(String nama) {
    final ok = _profile.tambahHobi(nama);
    if (ok) emit(List.unmodifiable(_profile.hobi));
    return ok;
  }

  /// Mengembalikan posisi lama (untuk "Urungkan"), atau -1.
  int hapus(String nama) {
    final posisi = _profile.hapusHobi(nama);
    emit(List.unmodifiable(_profile.hobi));
    return posisi;
  }

  void sisipkan(int posisi, String nama) {
    _profile.sisipkanHobi(posisi, nama);
    emit(List.unmodifiable(_profile.hobi));
  }
}
