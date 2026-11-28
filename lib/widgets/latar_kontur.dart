import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Latar bergaris kontur lereng (tiga puncak, masing-masing berlapis cincin tak beraturan).
/// Digambar mengisi layar seperti `background-size: cover`, dan tetap diam saat halaman digulir.
class LatarKontur extends StatelessWidget {
  const LatarKontur({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final terang = skema.brightness == Brightness.light;
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _KonturPainter(
            skema.primary.withValues(alpha: terang ? 0.16 : 0.11),
          ),
        ),
      ),
    );
  }
}

class _KonturPainter extends CustomPainter {
  const _KonturPainter(this.warna);

  final Color warna;

  // Kanvas rancangan 1600 x 1200: pusat (x, y), fase, dan kepipihan tiap puncak.
  static const _puncak = [
    (1250.0, 260.0, 0.4, 0.8),
    (260.0, 980.0, 2.1, 0.85),
    (820.0, 640.0, 4.0, 0.7),
  ];

  Path _cincin(double cx, double cy, double jari, double fase, double pipih) {
    final p = Path();
    for (var i = 0; i <= 180; i++) {
      final t = i / 180 * 2 * math.pi;
      final r =
          jari *
          (1 +
              0.13 * math.sin(3 * t + fase) +
              0.07 * math.sin(5 * t + fase * 1.7) +
              0.04 * math.sin(9 * t + fase * 0.6));
      final x = cx + r * math.cos(t) * 1.25;
      final y = cy + r * math.sin(t) * pipih;
      i == 0 ? p.moveTo(x, y) : p.lineTo(x, y);
    }
    return p..close();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final skala = math.max(size.width / 1600, size.height / 1200);
    canvas
      ..translate(
        (size.width - 1600 * skala) / 2,
        (size.height - 1200 * skala) / 2,
      )
      ..scale(skala);
    final garis = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..color = warna;
    for (final (cx, cy, fase, pipih) in _puncak) {
      for (var k = 1; k <= 11; k++) {
        canvas.drawPath(
          _cincin(cx, cy, k * 46.0, fase + k * 0.05, pipih),
          garis,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_KonturPainter lama) => lama.warna != warna;
}
