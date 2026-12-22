import '../models/buku.dart';

final _dataDummy = <Map<String, dynamic>>[
  {
    'id': 1,
    'judul': 'Laskar Pelangi',
    'penulis': 'Andrea Hirata',
    'tahun': 2005,
    'kategori': 'Novel',
    'tersedia': true,
  },
  {
    'id': 2,
    'judul': 'Bumi Manusia',
    'penulis': 'Pramoedya Ananta Toer',
    'tahun': 1980,
    'kategori': 'Novel',
    'tersedia': false,
  },
  {
    'id': 3,
    'judul': 'Laut Bercerita',
    'penulis': 'Leila S. Chudori',
    'tahun': 2017,
    'kategori': 'Novel',
    'tersedia': true,
  },
  {
    'id': 4,
    'judul': 'Filosofi Teras',
    'penulis': 'Henry Manampiring',
    'tahun': 2018,
    'kategori': 'Pengembangan Diri',
    'tersedia': true,
  },
  {
    'id': 5,
    'judul': 'Atomic Habits',
    'penulis': 'James Clear',
    'tahun': 2018,
    'kategori': 'Pengembangan Diri',
    'tersedia': false,
  },
  {
    'id': 6,
    'judul': 'Clean Code',
    'penulis': 'Robert C. Martin',
    'tahun': 2008,
    'kategori': 'Teknologi',
    'tersedia': true,
  },
  {
    'id': 7,
    'judul': 'The Pragmatic Programmer',
    'penulis': 'Andrew Hunt & David Thomas',
    'tahun': 1999,
    'kategori': 'Teknologi',
    'tersedia': true,
  },
  {
    'id': 8,
    'judul': 'Negeri 5 Menara',
    'penulis': 'Ahmad Fuadi',
    'tahun': 2009,
    'kategori': 'Novel',
    'tersedia': false,
  },
];

class BukuService {
  static final List<Buku> _koleksi =
      _dataDummy.map((row) => Buku.fromJson(row)).toList();

  static Future<List<Buku>> muatBuku() async {
    await Future.delayed(const Duration(seconds: 1));
    return List<Buku>.from(_koleksi);
  }

  static List<Buku> get semua => List<Buku>.from(_koleksi);

  static int get jumlahTersedia =>
      _koleksi.where((item) => item.tersedia).length;

  static int get jumlahDipinjam =>
      _koleksi.where((item) => !item.tersedia).length;

  static Buku? cariById(int id) {
    for (final item in _koleksi) {
      if (item.id == id) return item;
    }
    return null;
  }

  static void tambah(Buku buku) {
    _koleksi.add(buku);
  }

  static int get idBaru => _koleksi.length + 1;
}
