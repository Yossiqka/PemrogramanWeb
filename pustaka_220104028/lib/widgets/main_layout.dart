import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PustakaKu'),
        actions: [
          TextButton(
            onPressed: () => context.go('/'),
            child: const Text('Beranda'),
          ),
          TextButton(
            onPressed: () => context.go('/buku'),
            child: const Text('Daftar Buku'),
          ),
          TextButton(
            onPressed: () => context.go('/tambah'),
            child: const Text('Tambah Buku'),
          ),
        ],
      ),
      body: child,
    );
  }
}
