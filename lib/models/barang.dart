class Barang {
  final String id;
  final String nama;
  final double harga;
  final String satuan;
  final String kategori;
  final String emoji;
  final String? imagePath; // Changed from imageUrl to imagePath for local storage
  final int stok; // Tambahan: jumlah stok barang

  Barang({
    required this.id,
    required this.nama,
    required this.harga,
    required this.satuan,
    required this.kategori,
    required this.emoji,
    this.imagePath,
    this.stok = 0,
  }) {
    if (harga < 0) throw ArgumentError('Harga tidak boleh negatif');
    if (nama.isEmpty) throw ArgumentError('Nama barang tidak boleh kosong');
    if (stok < 0) throw ArgumentError('Stok tidak boleh negatif');
  }

  @override
  String toString() {
    return 'Barang(id: $id, nama: $nama, harga: $harga, satuan: $satuan, kategori: $kategori, emoji: $emoji, stok: $stok)';
  }

  Barang copyWith({
    String? id,
    String? nama,
    double? harga,
    String? satuan,
    String? kategori,
    String? emoji,
    String? imagePath,
    int? stok,
  }) {
    return Barang(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
      satuan: satuan ?? this.satuan,
      kategori: kategori ?? this.kategori,
      emoji: emoji ?? this.emoji,
      imagePath: imagePath ?? this.imagePath,
      stok: stok ?? this.stok,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Barang &&
        other.id == id &&
        other.nama == nama &&
        other.harga == harga &&
        other.satuan == satuan &&
        other.kategori == kategori &&
        other.emoji == emoji &&
        other.imagePath == imagePath &&
        other.stok == stok;
  }

  @override
  int get hashCode {
    return Object.hash(id, nama, harga, satuan, kategori, emoji, imagePath, stok);
  }
}
