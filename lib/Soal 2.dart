import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LmsMainPage(),
  ));
}

const Color kPurplePrimary = Color(0xFF5E35B1);
const Color kPurpleBg = Color(0xFFF3EFFF);

class LmsMainPage extends StatefulWidget {
  const LmsMainPage({super.key});

  @override
  State<LmsMainPage> createState() => _LmsMainPageState();
}

class _LmsMainPageState extends State<LmsMainPage> {
  // 0: Error, 1: Loading, 2: Tersimpan (2), 3: Tersimpan (1), 4: Tersimpan (0)
  int _screenIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bool isJelajahTab = _screenIndex == 0 || _screenIndex == 1;
    final String savedCount = _screenIndex == 2
        ? '2'
        : _screenIndex == 3
        ? '1'
        : _screenIndex == 4
        ? '0'
        : '2';

    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FC),
      body: Column(
        children: [
          // Header Ungu Bergelombang
          ClipPath(
            clipper: WaveClipper(),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 36),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4527A0), Color(0xFF7E57C2)],
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.school,
                        color: kPurplePrimary, size: 26),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'LMS Kampus',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Future of Learning',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Konten Utama
          Expanded(
            child: _buildBody(),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: isJelajahTab ? 0 : 1,
        selectedItemColor: kPurplePrimary,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            if (index == 0) {
              _screenIndex = 0;
            } else {
              _screenIndex = 2;
            }
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Jelajah',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.bookmark),
            label: 'Tersimpan ($savedCount)',
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_screenIndex) {
      case 0:
        return _buildErrorScreen();
      case 1:
        return _buildLoadingScreen();
      case 2:
        return _buildSavedScreen(2);
      case 3:
        return _buildSavedScreen(1);
      case 4:
      default:
        return _buildSavedScreen(0);
    }
  }

  // Layar 1: Tidak dapat memuat kelas
  Widget _buildErrorScreen() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Icon(Icons.cloud_off_rounded,
                  size: 100, color: kPurplePrimary.withOpacity(0.35)),
              const CircleAvatar(
                radius: 18,
                backgroundColor: Colors.redAccent,
                child: Icon(Icons.close, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Tidak dapat memuat\nkelas dari server',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'Periksa koneksi internetmu\ndan coba lagi.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: () => setState(() => _screenIndex = 1),
              icon: const Icon(Icons.refresh),
              label: const Text('Coba Lagi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: kPurplePrimary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Kelas tersimpan tetap dapat dibuka.',
            style: TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ],
      ),
    );
  }

  // Layar 2: Menghubungkan kembali
  Widget _buildLoadingScreen() {
    return GestureDetector(
      onTap: () => setState(() => _screenIndex = 2),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.laptop_mac_rounded,
              size: 110, color: kPurplePrimary.withOpacity(0.7)),
          const SizedBox(height: 24),
          const CircularProgressIndicator(color: kPurplePrimary),
          const SizedBox(height: 20),
          const Text(
            'Menghubungkan kembali...',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Memuat daftar kelas dari server...',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }

  // Layar 3, 4, 5: Kelas Tersimpan
  Widget _buildSavedScreen(int count) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kelas Tersimpan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: kPurpleBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$count kelas',
                  style: const TextStyle(
                      color: kPurplePrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (count == 2) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.wifi_off, color: Colors.orange, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mode Offline',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13)),
                        Text(
                            'Menampilkan informasi kelas dari penyimpanan lokal (SQLite).',
                            style: TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _courseCard('Basis Data', 'Sinta', Icons.storage,
                    () => setState(() => _screenIndex = 3)),
            _courseCard('Pemrograman Flutter', 'Andi', Icons.flutter_dash,
                    () => setState(() => _screenIndex = 3)),
          ] else if (count == 1) ...[
            _courseCard('Pemrograman Flutter', 'Andi', Icons.flutter_dash,
                    () => setState(() => _screenIndex = 4)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                children: [
                  Icon(Icons.cloud_done, color: Colors.green, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Disimpan di perangkat',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13)),
                        Text(
                            'Informasi kelas favorit tersedia meskipun tanpa internet.',
                            style: TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.inventory_2_outlined,
                        size: 90, color: kPurplePrimary.withOpacity(0.4)),
                    const SizedBox(height: 16),
                    const Text(
                      'Belum ada kelas\ntersimpan',
                      textAlign: TextAlign.center,
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Simpan kelas favorit dari tab Jelajah\nagar informasinya tersedia secara offline.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _courseCard(
      String title, String lecturer, IconData icon, VoidCallback onDelete) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1A237E),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.lightBlueAccent, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text(lecturer,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          InkWell(
            onTap: onDelete,
            child: const Column(
              children: [
                Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                Text('Hapus',
                    style: TextStyle(color: Colors.redAccent, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 20);
    path.quadraticBezierTo(
        size.width * 0.25, size.height, size.width * 0.5, size.height - 15);
    path.quadraticBezierTo(
        size.width * 0.75, size.height - 30, size.width, size.height - 10);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}