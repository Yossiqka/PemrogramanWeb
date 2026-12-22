import 'package:flutter/material.dart';
import '../models/buku.dart';
import 'tombol_favorit.dart';

class BukuCard extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onTap;

  const BukuCard({
    super.key,
    required this.buku,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.teal.shade100,
                child: Text(buku.judul[0].toUpperCase()),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      buku.judul,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${buku.penulis} · ${buku.tahun}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Chip(
                      label: Text(buku.status),
                      backgroundColor: buku.tersedia
                          ? Colors.green.shade100
                          : Colors.orange.shade100,
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
              ),
              const TombolFavorit(),
            ],
          ),
        ),
      ),
    );
  }
}
