import 'package:flutter/material.dart';

/// Kata kunci (huruf kecil) pada nama hobi dan ikon yang dipilih otomatis.
/// Urutan penting: yang lebih spesifik ditaruh lebih dulu.
const _ikonPerKata = <(List<String>, IconData)>[
  (['youtube', 'video', 'vlog', 'streaming'], Icons.smart_display_rounded),
  (
    ['anime', 'film', 'drama', 'serial', 'bioskop', 'nonton', 'tv'],
    Icons.theaters_rounded,
  ),
  (['musik', 'music', 'lagu', 'podcast', 'dengar'], Icons.headphones_rounded),
  (['nyanyi', 'karaoke', 'vokal'], Icons.mic_rounded),
  (['gitar', 'piano', 'drum', 'bermusik'], Icons.piano_rounded),
  (['komik', 'manga', 'novel', 'buku', 'baca'], Icons.menu_book_rounded),
  (['menulis', 'nulis', 'blog', 'puisi'], Icons.edit_rounded),
  (['game', 'gaming', 'ngegame', 'esport'], Icons.sports_esports_rounded),
  (['coding', 'ngoding', 'program', 'linux', 'hacking'], Icons.code_rounded),
  (['foto', 'kamera', 'photography'], Icons.camera_alt_rounded),
  (
    ['gambar', 'menggambar', 'lukis', 'desain', 'ilustrasi'],
    Icons.brush_rounded,
  ),
  (['sepeda', 'gowes', 'bersepeda'], Icons.directions_bike_rounded),
  (['renang', 'berenang'], Icons.pool_rounded),
  (['gunung', 'hiking', 'mendaki', 'camping', 'kemah'], Icons.hiking_rounded),
  (
    ['traveling', 'jalan-jalan', 'wisata', 'liburan', 'backpack'],
    Icons.flight_rounded,
  ),
  (['basket'], Icons.sports_basketball_rounded),
  (['futsal', 'bola', 'sepak', 'sepakbola'], Icons.sports_soccer_rounded),
  (
    ['gym', 'fitness', 'olahraga', 'lari', 'jogging'],
    Icons.fitness_center_rounded,
  ),
  (['yoga', 'meditasi'], Icons.self_improvement_rounded),
  (['kopi', 'ngopi', 'cafe', 'kafe', 'teh'], Icons.local_cafe_rounded),
  (
    ['masak', 'memasak', 'kuliner', 'makan', 'baking'],
    Icons.restaurant_rounded,
  ),
  (['berkebun', 'tanaman', 'bunga', 'kebun'], Icons.yard_rounded),
  (['mancing', 'memancing'], Icons.phishing_rounded),
  (['belanja', 'thrifting', 'koleksi'], Icons.shopping_bag_rounded),
  (['hewan', 'kucing', 'anjing', 'pet'], Icons.pets_rounded),
];

/// Ikon hobi menurut kata kunci pada namanya; hobi lain memakai ikon hati.
IconData ikonHobi(String hobi) {
  final h = hobi.toLowerCase();
  for (final (kata, ikon) in _ikonPerKata) {
    if (kata.any(h.contains)) return ikon;
  }
  return Icons.favorite_rounded;
}

class HobbyItem extends StatelessWidget {
  const HobbyItem({super.key, required this.hobi, required this.onHapus});

  final String hobi;
  final VoidCallback onHapus;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final skema = tema.colorScheme;
    return SizedBox(
      width: 148,
      child: Card(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 18, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: skema.secondary.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      ikonHobi(hobi),
                      color: skema.secondary,
                      size: 28,
                    ),
                  ),
                  Text(
                    hobi,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: tema.textTheme.titleSmall,
                  ),
                ],
              ),
            ),
            Positioned(
              top: 2,
              right: 2,
              child: IconButton(
                tooltip: 'Hapus $hobi',
                visualDensity: VisualDensity.compact,
                iconSize: 18,
                color: skema.onSurfaceVariant,
                onPressed: onHapus,
                icon: const Icon(Icons.close_rounded),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
