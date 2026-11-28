import 'package:flutter/material.dart';

import '../models/profile.dart';

/// Kartu utama: banner, foto (Stack), nama, NIM, jurusan, dan status.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.profile,
    required this.gelap,
    required this.onGantiTema,
  });

  final Profile profile;
  final bool gelap;
  final VoidCallback onGantiTema;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final skema = tema.colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              SizedBox(
                height: 150,
                width: double.infinity,
                child: CustomPaint(
                  painter: _BannerPainter(
                    Color.lerp(
                      skema.primary,
                      Colors.black,
                      gelap ? 0.55 : 0.3,
                    )!,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: IconButton.filledTonal(
                  tooltip: gelap ? 'Mode terang' : 'Mode gelap',
                  onPressed: onGantiTema,
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (c, a) => RotationTransition(
                      turns: Tween(begin: 0.75, end: 1.0).animate(a),
                      child: FadeTransition(opacity: a, child: c),
                    ),
                    child: Icon(
                      gelap
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      key: ValueKey(gelap),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 150 - 56,
                child: _Foto(profile: profile),
              ),
            ],
          ),
          const SizedBox(height: 64),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              children: [
                Text(
                  profile.nama,
                  textAlign: TextAlign.center,
                  style: tema.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'NIM ${profile.nim}',
                  style: tema.textTheme.titleSmall?.copyWith(
                    color: skema.primary,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  profile.kampus.isEmpty
                      ? profile.jurusan
                      : '${profile.jurusan}, ${profile.kampus}',
                  textAlign: TextAlign.center,
                  style: tema.textTheme.bodyMedium?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                _StatusChip(status: profile.status),
                const SizedBox(height: 14),
                Text(
                  profile.ringkasan(),
                  textAlign: TextAlign.center,
                  style: tema.textTheme.bodySmall?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Foto extends StatelessWidget {
  const _Foto({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: skema.surface,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipOval(
        child: SizedBox(
          width: 102,
          height: 102,
          // Letakkan foto di assets/foto.jpg; bila belum ada, tampil inisial.
          child: Image.asset(
            'assets/foto.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => ColoredBox(
              color: skema.primary,
              child: Center(
                child: Text(
                  profile.inisial,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(color: skema.onPrimary),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final StatusMahasiswa status;

  Color get _warna => switch (status) {
    StatusMahasiswa.aktif => const Color(0xFF16A34A),
    StatusMahasiswa.cuti => const Color(0xFFD97706),
    StatusMahasiswa.lulus => const Color(0xFF2563EB),
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: _warna.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: _warna, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            'Mahasiswa ${status.label}',
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: _warna),
          ),
        ],
      ),
    );
  }
}

/// Banner datar dengan garis kontur melingkar, tanpa gradasi.
class _BannerPainter extends CustomPainter {
  const _BannerPainter(this.warna);

  final Color warna;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = warna);
    final garis = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = Colors.white.withValues(alpha: 0.12);
    final pusat = Offset(size.width * 0.82, size.height * 0.1);
    for (var i = 1; i <= 7; i++) {
      canvas.drawCircle(pusat, 26.0 * i, garis);
    }
    final pusat2 = Offset(size.width * 0.06, size.height * 1.0);
    for (var i = 1; i <= 4; i++) {
      canvas.drawCircle(pusat2, 30.0 * i, garis);
    }
  }

  @override
  bool shouldRepaint(_BannerPainter lama) => lama.warna != warna;
}
