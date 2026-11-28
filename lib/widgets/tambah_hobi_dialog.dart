import 'package:flutter/material.dart';

import 'hobby_item.dart';

/// Dialog isian hobi baru. Mengembalikan teks hobi, atau null bila dibatalkan.
Future<String?> tampilkanDialogTambahHobi(
  BuildContext context, {
  required bool Function(String) sudahAda,
}) {
  return showDialog<String>(
    context: context,
    builder: (_) => _DialogTambahHobi(sudahAda: sudahAda),
  );
}

class _DialogTambahHobi extends StatefulWidget {
  const _DialogTambahHobi({required this.sudahAda});

  final bool Function(String) sudahAda;

  @override
  State<_DialogTambahHobi> createState() => _DialogTambahHobiState();
}

class _DialogTambahHobiState extends State<_DialogTambahHobi> {
  final _kontrol = TextEditingController();
  String? _galat;

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  void _simpan() {
    final teks = _kontrol.text.trim();
    if (teks.isEmpty) {
      setState(() => _galat = 'Nama hobi wajib diisi.');
    } else if (widget.sudahAda(teks)) {
      setState(() => _galat = 'Hobi ini sudah ada di daftar.');
    } else {
      Navigator.pop(context, teks);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Tambah hobi'),
      content: TextField(
        controller: _kontrol,
        autofocus: true,
        maxLength: 24,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _simpan(),
        // Ikon pratinjau mengikuti ketikan, persis seperti yang akan dipakai kartu hobi.
        onChanged: (_) => setState(() => _galat = null),
        decoration: InputDecoration(
          labelText: 'Nama hobi',
          hintText: 'mis. Fotografi',
          helperText: 'Ikon dipilih otomatis.',
          errorText: _galat,
          prefixIcon: Icon(ikonHobi(_kontrol.text)),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _simpan, child: const Text('Tambah')),
      ],
    );
  }
}
