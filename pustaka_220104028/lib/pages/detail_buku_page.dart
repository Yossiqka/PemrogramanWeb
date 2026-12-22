import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../widgets/konten_terpusat.dart';

class DetailBukuPage extends StatelessWidget {
  final int? id;

  const DetailBukuPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final buku = id != null ? BukuService.cariById(id!) : null;

    if (buku == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Buku tidak ditemukan'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.go('/buku'),
              child: const Text('Kembali ke daftar'),
            ),
          ],
        ),
      );
    }

    return SingleChildScrollView(
      child: KontenTerpusat(
        lebarMaks: 600,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  buku.judul,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Penulis: ${buku.penulis}'),
                const SizedBox(height: 4),
                Text('Tahun: ${buku.tahun}'),
                const SizedBox(height: 4),
                Text('Kategori: ${buku.kategori}'),
                const SizedBox(height: 12),
                Chip(
                  label: Text(buku.status),
                  backgroundColor: buku.tersedia
                      ? Colors.green.shade100
                      : Colors.orange.shade100,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () => context.go('/buku'),
                  child: const Text('Kembali ke daftar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
