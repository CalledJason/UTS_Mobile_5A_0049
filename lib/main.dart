import 'package:flutter/material.dart';

void main() {
  runApp(const SeminarKampusApp());
}

class SeminarKampusApp extends StatelessWidget {
  const SeminarKampusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Seminar Kampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5B4BDB),
          primary: const Color(0xFF5B4BDB),
        ),
      ),
      home: const BerandaPage(),
    );
  }
}

// Placeholder sementara sebelum BerandaPage lengkap di Commit 2
class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Setup Base App & Visual Assets')),
    );
  }
}

// ============================================================================
// KOMPONEN ASET VISUAL PROSEDURAL (PURE DART)
// ============================================================================

/// 1. Siluet Gedung Kampus untuk latar bawah Layar 2 & Layar 4
class SiluetGedungKampus extends StatelessWidget {
  final String? caption;
  const SiluetGedungKampus({super.key, this.caption});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Lengkungan bukit/awan ungu pucat di belakang
          Container(
            height: 55,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFEDE9FE).withOpacity(0.7),
              borderRadius: const BorderRadius.vertical(
                top: Radius.elliptical(220, 45),
              ),
            ),
          ),
          // Deretan gedung bertingkat dengan jendela
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildGedung(width: 36, height: 52, color: const Color(0xFFE2E8F0)),
                const SizedBox(width: 6),
                _buildGedung(width: 50, height: 76, color: const Color(0xFFD8B4FE).withOpacity(0.45)),
                const SizedBox(width: 6),
                _buildGedung(width: 44, height: 64, color: const Color(0xFFE2E8F0)),
                const SizedBox(width: 6),
                _buildGedung(width: 34, height: 46, color: const Color(0xFFCBD5E1).withOpacity(0.65)),
              ],
            ),
          ),
          if (caption != null)
            Positioned(
              bottom: 0,
              child: Text(
                caption!,
                style: const TextStyle(fontSize: 11, color: Colors.black38),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildGedung({
    required double width,
    required double height,
    required Color color,
  }) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
      ),
      child: Wrap(
        spacing: 4,
        runSpacing: 5,
        alignment: WrapAlignment.center,
        children: List.generate(
          6,
              (_) => Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(1.5),
            ),
          ),
        ),
      ),
    );
  }
}

/// 2. Thumbnail Ilustrasi Berlapis untuk Kartu Acara
class ThumbnailAcara extends StatelessWidget {
  final IconData mainIcon;
  final IconData badgeIcon;
  final List<Color> gradientColors;
  final double width;
  final double height;

  const ThumbnailAcara({
    super.key,
    required this.mainIcon,
    required this.badgeIcon,
    this.gradientColors = const [Color(0xFF312E81), Color(0xFF6366F1)],
    this.width = 70,
    this.height = 76,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -12,
            right: -12,
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Center(
            child: Icon(mainIcon, color: Colors.white, size: width * 0.46),
          ),
          Positioned(
            bottom: 7,
            right: 7,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Color(0xFF38BDF8),
                shape: BoxShape.circle,
              ),
              child: Icon(badgeIcon, color: Colors.white, size: 10),
            ),
          ),
        ],
      ),
    );
  }
}