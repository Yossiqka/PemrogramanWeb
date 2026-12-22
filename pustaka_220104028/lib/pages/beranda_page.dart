import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../widgets/buku_card.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/konten_terpusat.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final terbaru = BukuService.semua.take(3).toList();

    return SingleChildScrollView(
      child: KontenTerpusat(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.teal.shade700,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Stack(
                children: [
                  Positioned(
                    right: 24,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Icon(
                        Icons.menu_book,
                        size: 96,
                        color: Colors.white24,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    bottom: 24,
                    child: Text(
                      'Selamat datang di PustakaKu',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: KartuStatistik(
                    ikon: Icons.auto_stories,
                    angka: '${BukuService.semua.length}',
                    label: 'Total Buku',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: KartuStatistik(
                    ikon: Icons.check_circle_outline,
                    angka: '${BukuService.jumlahTersedia}',
                    label: 'Tersedia',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: KartuStatistik(
                    ikon: Icons.hourglass_bottom,
                    angka: '${BukuService.jumlahDipinjam}',
                    label: 'Dipinjam',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Koleksi Terbaru',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () => context.go('/buku'),
                  child: const Text('Lihat semua buku'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final buku in terbaru)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: BukuCard(
                  buku: buku,
                  onTap: () => context.push('/buku/${buku.id}'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
