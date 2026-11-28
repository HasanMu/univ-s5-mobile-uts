import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'cubit/hobi_cubit.dart';
import 'models/data_profil.dart';
import 'models/profile.dart';
import 'pages/profil_page.dart';

void main() => runApp(const ProfilApp());

class ProfilApp extends StatefulWidget {
  const ProfilApp({super.key});

  @override
  State<ProfilApp> createState() => _ProfilAppState();
}

class _ProfilAppState extends State<ProfilApp> {
  final Profile _profile = buatProfilSaya();
  ThemeMode _mode = ThemeMode.system;

  // setState mengganti tema seluruh aplikasi.
  void _gantiTema(bool gelap) =>
      setState(() => _mode = gelap ? ThemeMode.dark : ThemeMode.light);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HobiCubit(_profile),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Profil ${_profile.nama}',
        theme: _buatTema(Brightness.light),
        darkTheme: _buatTema(Brightness.dark),
        themeMode: _mode,
        home: ProfilPage(profile: _profile, onGantiTema: _gantiTema),
      ),
    );
  }
}

/// Ketebalan ditetapkan di tema (sebelum google_fonts memilih berkasnya), supaya
/// memakai file font tebal yang asli di assets/google_fonts, bukan tebal tiruan.
TextTheme _tebalkan(TextTheme t) => t.copyWith(
  headlineMedium: t.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
  headlineSmall: t.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
  titleLarge: t.titleLarge?.copyWith(fontWeight: FontWeight.w800),
  titleSmall: t.titleSmall?.copyWith(fontWeight: FontWeight.w700),
  labelLarge: t.labelLarge?.copyWith(fontWeight: FontWeight.w700),
);

/// ThemeData global. Palet: teal sebagai primary, amber sebagai secondary,
/// latar biru-kehijauan sangat pucat (terang) atau biru-hitam (gelap).
ThemeData _buatTema(Brightness b) {
  final terang = b == Brightness.light;
  final skema = ColorScheme(
    brightness: b,
    primary: terang ? const Color(0xFF0D9488) : const Color(0xFF2DD4BF),
    onPrimary: terang ? Colors.white : const Color(0xFF042F2E),
    secondary: terang ? const Color(0xFFD97706) : const Color(0xFFFBBF24),
    onSecondary: terang ? Colors.white : const Color(0xFF2B1A00),
    error: const Color(0xFFDC2626),
    onError: Colors.white,
    surface: terang ? Colors.white : const Color(0xFF141E26),
    onSurface: terang ? const Color(0xFF10211F) : const Color(0xFFE6F0EE),
    onSurfaceVariant: terang
        ? const Color(0xFF4B5F5C)
        : const Color(0xFF9DB3AF),
    surfaceContainerHighest: terang
        ? const Color(0xFFE3EBEA)
        : const Color(0xFF1F2C35),
    outline: terang ? const Color(0xFFB7C6C3) : const Color(0xFF3A4B54),
  );

  final dasar = ThemeData(
    brightness: b,
    colorScheme: skema,
    useMaterial3: true,
  );
  return dasar.copyWith(
    scaffoldBackgroundColor: terang
        ? const Color(0xFFEAF1F0)
        : const Color(0xFF0B1217),
    textTheme: GoogleFonts.beVietnamProTextTheme(_tebalkan(dasar.textTheme))
        .apply(bodyColor: skema.onSurface, displayColor: skema.onSurface),
    cardTheme: CardThemeData(
      elevation: terang ? 3 : 0,
      color: skema.surface,
      shadowColor: const Color(0xFF0D9488).withValues(alpha: 0.28),
      surfaceTintColor: Colors.transparent,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    chipTheme: ChipThemeData(
      side: BorderSide.none,
      backgroundColor: skema.surface,
      selectedColor: skema.primary.withValues(alpha: 0.18),
      shape: const StadiumBorder(),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: skema.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
    ),
  );
}
