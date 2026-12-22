import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/validators.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/konten_terpusat.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulInput = TextEditingController();
  final _penulisInput = TextEditingController();
  final _tahunInput = TextEditingController();

  String? _kategori;
  bool _tersedia = true;

  @override
  void dispose() {
    _judulInput.dispose();
    _penulisInput.dispose();
    _tahunInput.dispose();
    super.dispose();
  }

  void _bersihkan() {
    _formKey.currentState?.reset();
    _judulInput.clear();
    _penulisInput.clear();
    _tahunInput.clear();
    setState(() {
      _kategori = null;
      _tersedia = true;
    });
  }

  void _simpanData() {
    if (!_formKey.currentState!.validate()) return;

    final bukuBaru = Buku(
      id: BukuService.idBaru,
      judul: _judulInput.text.trim(),
      penulis: _penulisInput.text.trim(),
      tahun: int.parse(_tahunInput.text.trim()),
      kategori: _kategori!,
      tersedia: _tersedia,
    );

    BukuService.tambah(bukuBaru);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Buku ${bukuBaru.judul} berhasil ditambahkan')),
    );

    _bersihkan();
    context.go('/buku');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: KontenTerpusat(
        lebarMaks: 480,
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _judulInput,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                  border: OutlineInputBorder(),
                ),
                validator: (v) {
                  final err = Validators.wajib(v, 'Judul');
                  if (err != null) return err;
                  if (v!.trim().length < 3) {
                    return 'Judul minimal 3 karakter';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _penulisInput,
                decoration: const InputDecoration(
                  labelText: 'Penulis',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => Validators.wajib(v, 'Penulis'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _tahunInput,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tahun terbit',
                  border: OutlineInputBorder(),
                ),
                validator: Validators.tahun,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _kategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Novel', child: Text('Novel')),
                  DropdownMenuItem(
                    value: 'Pengembangan Diri',
                    child: Text('Pengembangan Diri'),
                  ),
                  DropdownMenuItem(
                    value: 'Teknologi',
                    child: Text('Teknologi'),
                  ),
                ],
                onChanged: (val) => setState(() => _kategori = val),
                validator: (v) =>
                    v == null ? 'Kategori wajib dipilih' : null,
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                title: const Text('Buku tersedia'),
                value: _tersedia,
                onChanged: (val) => setState(() => _tersedia = val),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _bersihkan,
                      child: const Text('Reset'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _simpanData,
                      child: const Text('Simpan'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
