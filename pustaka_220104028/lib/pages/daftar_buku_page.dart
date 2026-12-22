import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/buku_card.dart';
import '../widgets/konten_terpusat.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  late Future<List<Buku>> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = BukuService.muatBuku();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Buku>>(
      future: _futureData,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final listBuku = snapshot.data ?? [];

        return KontenTerpusat(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Menampilkan ${listBuku.length} buku',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 600) {
                      return ListView.builder(
                        itemCount: listBuku.length,
                        itemBuilder: (context, i) {
                          final item = listBuku[i];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: BukuCard(
                              buku: item,
                              onTap: () => context.push('/buku/${item.id}'),
                            ),
                          );
                        },
                      );
                    }
                    return GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
                        maxCrossAxisExtent: 400,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1.9,
                      ),
                      itemCount: listBuku.length,
                      itemBuilder: (context, i) {
                        final item = listBuku[i];
                        return BukuCard(
                          buku: item,
                          onTap: () => context.push('/buku/${item.id}'),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
