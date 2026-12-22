class Validators {
  static String? wajib(String? v, [String label = 'Data']) {
    if (v == null || v.trim().isEmpty) {
      return '$label wajib diisi';
    }
    return null;
  }

  static String? tahun(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Tahun terbit wajib diisi';
    }
    final nilai = int.tryParse(v.trim());
    final batasAtas = DateTime.now().year;
    if (nilai == null) {
      return 'Tahun harus berupa angka';
    }
    if (nilai < 1900 || nilai > batasAtas) {
      return 'Tahun harus antara 1900 - $batasAtas';
    }
    return null;
  }
}
