import 'package:flutter/material.dart';

import '../models/skill.dart';

Color warnaKategori(KategoriSkill k) => switch (k) {
  KategoriSkill.backend => const Color(0xFF0D9488),
  KategoriSkill.frontend => const Color(0xFFD97706),
  KategoriSkill.mobile => const Color(0xFF6366F1),
  KategoriSkill.database => const Color(0xFFE11D48),
};

class SkillItem extends StatelessWidget {
  const SkillItem({super.key, required this.skill});

  final Skill skill;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final warna = warnaKategori(skill.kategori);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: warna.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(skill.kategori.ikon, size: 20, color: warna),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    skill.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tema.textTheme.titleSmall,
                  ),
                  Text(
                    skill.kategori.label,
                    style: tema.textTheme.labelSmall?.copyWith(
                      color: tema.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
