import 'package:flutter/material.dart';

/// Judul bagian dengan keterangan kecil dan aksi opsional di kanan.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.judul,
    this.keterangan,
    this.aksi,
  });

  final String judul;
  final String? keterangan;
  final Widget? aksi;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(judul, style: tema.textTheme.titleLarge),
              if (keterangan != null)
                Text(
                  keterangan!,
                  style: tema.textTheme.bodySmall?.copyWith(
                    color: tema.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
        ?aksi,
      ],
    );
  }
}
