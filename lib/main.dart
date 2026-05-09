import 'package:flutter/material.dart';
import 'pages/jadwal_page.dart';
import 'pages/nilai_page.dart';
import 'pages/absensi_page.dart';
import 'pages/tugas_page.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Entry point & app configuration
// ─────────────────────────────────────────────────────────────────────────────
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Akademik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const DashboardPage(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Dashboard Page
// ─────────────────────────────────────────────────────────────────────────────
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  void _showSnackBar(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // Data menu navigasi — setiap item memiliki warna, ikon, label, dan target halaman.
  // Disimpan sebagai List<Map> agar bisa diiterasi tanpa menulis widget berulang.
  List<Map<String, dynamic>> _menuItems(BuildContext context) => [
    {
      'label': 'Jadwal',
      'icon': Icons.calendar_today_rounded,
      'gradient': const LinearGradient(colors: [Color(0xFF3949AB), Color(0xFF5C6BC0)]),
      'page': const JadwalPage(),
    },
    {
      'label': 'Nilai',
      'icon': Icons.grade_rounded,
      'gradient': const LinearGradient(colors: [Color(0xFF00897B), Color(0xFF26A69A)]),
      'page': const NilaiPage(),
    },
    {
      'label': 'Absensi',
      'icon': Icons.fact_check_rounded,
      'gradient': const LinearGradient(colors: [Color(0xFFF4511E), Color(0xFFFF7043)]),
      'page': const AbsensiPage(),
    },
    {
      'label': 'Tugas',
      'icon': Icons.assignment_rounded,
      'gradient': const LinearGradient(colors: [Color(0xFF6A1B9A), Color(0xFF9C27B0)]),
      'page': const TugasPage(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final menus = _menuItems(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4FF),

      // ── AppBar ─────────────────────────────────────────────────────────────
      // AppBar standar Material Design — mendukung title & actions secara terintegrasi.
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Dashboard Akademik',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_rounded),
            tooltip: 'Notifikasi',
            onPressed: () => _showSnackBar(context, 'Tidak ada notifikasi baru'),
          ),
        ],
      ),

      // ── Body ───────────────────────────────────────────────────────────────
      // SingleChildScrollView agar tidak terjadi overflow pada layar kecil.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // ── Header Gradient ──────────────────────────────────────────────
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Color(0xFF5C6BC0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              child: Column(
                children: [

                  // ── Student Info Card ──────────────────────────────────────
                  // Card dengan efek kaca (glassmorphism) di atas gradient header.
                  // Memisahkan informasi profil secara visual — pola Material Design.
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
                    ),
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        // Avatar profil
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white.withOpacity(0.6), width: 2),
                          ),
                          child: const Icon(Icons.person_rounded, color: Colors.white, size: 34),
                        ),
                        const SizedBox(width: 16),
                        // Info teks: nama, NIM, semester
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Budi Santoso',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text('NIM: 123456789', style: TextStyle(color: Colors.white70, fontSize: 13)),
                              SizedBox(height: 2),
                              Text('Semester 5', style: TextStyle(color: Colors.white70, fontSize: 13)),
                            ],
                          ),
                        ),
                        // IPK badge di kanan
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: Colors.white.withOpacity(0.4)),
                          ),
                          child: const Column(
                            children: [
                              Text('IPK', style: TextStyle(color: Colors.white70, fontSize: 11)),
                              SizedBox(height: 2),
                              Text('3.72', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ── Menu Label ────────────────────────────────────────────
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Menu Utama',
                      style: TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // ── Horizontal Scrollable Menu Row ────────────────────────
                  // SingleChildScrollView horizontal + Row dipilih untuk menu
                  // dengan jumlah item sedikit yang perlu dapat discroll
                  // tanpa memerlukan grid layout yang lebih kompleks.
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(menus.length, (index) {
                        final item = menus[index];
                        return Padding(
                          padding: EdgeInsets.only(
                            right: index < menus.length - 1 ? 12 : 0,
                          ),
                          // InkWell di dalam Card memberi efek ripple saat di-tap.
                          // Navigator.push() dipakai untuk transisi ke halaman baru
                          // dengan back button otomatis dari Flutter.
                          child: GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => item['page'] as Widget),
                            ),
                            child: Container(
                              width: 90,
                              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                              decoration: BoxDecoration(
                                gradient: item['gradient'] as LinearGradient,
                                borderRadius: BorderRadius.circular(18),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Icon(item['icon'] as IconData, color: Colors.white, size: 32),
                                  const SizedBox(height: 8),
                                  Text(
                                    item['label'] as String,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            // ── Konten bawah header ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Ringkasan statistik ──────────────────────────────────
                  const Text(
                    'Ringkasan',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _StatCard(label: 'Jadwal Hari Ini', value: '3 MK', color: Colors.indigo),
                      const SizedBox(width: 12),
                      _StatCard(label: 'Tugas Pending', value: '4 Tugas', color: Colors.deepPurple),
                      const SizedBox(width: 12),
                      _StatCard(label: 'Rata-rata Hadir', value: '88%', color: Colors.orange),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // ── ElevatedButton Laporan ────────────────────────────────
                  // ElevatedButton.icon sebagai call-to-action utama halaman.
                  // Tampilannya yang menonjol memandu pengguna ke aksi terpenting.
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        elevation: 4,
                      ),
                      icon: const Icon(Icons.bar_chart_rounded),
                      label: const Text('Lihat Laporan Akademik'),
                      onPressed: () => _showSnackBar(context, 'Membuka laporan akademik...'),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget pembantu: kartu statistik kecil di bawah header
// ─────────────────────────────────────────────────────────────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.12), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          children: [
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
