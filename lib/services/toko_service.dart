import '../models/barang.dart';

class TokoService {
  static final List<Barang> _katalog = [
    Barang(id: 'BRG001', nama: 'Beras 5kg', harga: 65000, satuan: 'pcs', kategori: 'Sembako', emoji: '🌾'),
    Barang(id: 'BRG002', nama: 'Telur 1kg', harga: 28000, satuan: 'pcs', kategori: 'Sembako', emoji: '🥚'),
    Barang(id: 'BRG003', nama: 'Gula Pasir 1kg', harga: 15000, satuan: 'pcs', kategori: 'Sembako', emoji: '🫙'),
    Barang(id: 'BRG004', nama: 'Minyak Goreng', harga: 18000, satuan: 'liter', kategori: 'Sembako', emoji: '🧴'),
    Barang(id: 'BRG005', nama: 'Tepung Terigu', harga: 12000, satuan: 'pcs', kategori: 'Sembako', emoji: '🌟'),
    Barang(id: 'BRG006', nama: 'Garam Halus', harga: 5000, satuan: 'pcs', kategori: 'Sembako', emoji: '🧂'),
    Barang(id: 'BRG007', nama: 'Kecap Manis', harga: 8000, satuan: 'pcs', kategori: 'Bumbu', emoji: '🍶'),
    Barang(id: 'BRG008', nama: 'Sawi Hijau', harga: 5000, satuan: 'ikat', kategori: 'Sayur', emoji: '🥬'),
    Barang(id: 'BRG009', nama: 'Wortel 500g', harga: 7000, satuan: 'pcs', kategori: 'Sayur', emoji: '🥕'),
    Barang(id: 'BRG010', nama: 'Air Mineral', harga: 3500, satuan: 'botol', kategori: 'Minuman', emoji: '💧'),
    Barang(id: 'BRG011', nama: 'Apel Fuji', harga: 25000, satuan: 'kg', kategori: 'Buah', emoji: '🍎'),
    Barang(id: 'BRG012', nama: 'Pisang Cavendish', harga: 15000, satuan: 'sisir', kategori: 'Buah', emoji: '🍌'),
    Barang(id: 'BRG013', nama: 'Jeruk Mandarin', harga: 30000, satuan: 'kg', kategori: 'Buah', emoji: '🍊'),
    Barang(id: 'BRG014', nama: 'Susu UHT', harga: 12000, satuan: 'pcs', kategori: 'Minuman', emoji: '🥛'),
    Barang(id: 'BRG015', nama: 'Roti Tawar', harga: 18000, satuan: 'pcs', kategori: 'Roti', emoji: '🍞'),
    Barang(id: 'BRG016', nama: 'Keju Cheddar', harga: 45000, satuan: 'pcs', kategori: 'Susus', emoji: '🧀'),
    Barang(id: 'BRG017', nama: 'Daging Ayam', harga: 35000, satuan: 'kg', kategori: 'Daging', emoji: '🍗'),
    Barang(id: 'BRG018', nama: 'Ikan Tuna', harga: 55000, satuan: 'kg', kategori: 'Ikan', emoji: '🐟'),
    Barang(id: 'BRG019', nama: 'Mie Instan', harga: 2500, satuan: 'pcs', kategori: 'Makanan Instan', emoji: '🍜'),
    Barang(id: 'BRG020', nama: 'Cokelat Batang', harga: 15000, satuan: 'pcs', kategori: 'Snack', emoji: '🍫'),
  ];

  List<Barang> get katalog => List.unmodifiable(_katalog);

  List<Barang> cariBarang(String keyword) {
    final query = keyword.toLowerCase().trim();
    if (query.isEmpty) return katalog;

    return _katalog.where((barang) {
      return barang.nama.toLowerCase().contains(query) || barang.kategori.toLowerCase().contains(query);
    }).toList();
  }

  List<Barang> filterKategori(String kategori) {
    if (kategori == 'Semua') {
      return katalog;
    }
    return _katalog.where((barang) => barang.kategori == kategori).toList();
  }

  List<String> get semuaKategori {
    final categories = <String>{'Semua'};
    categories.addAll(_katalog.map((barang) => barang.kategori));
    return categories.toList();
  }

  bool tambahBarangKatalog(Barang b) {
    final exists = _katalog.any((barang) => barang.id == b.id);
    if (exists) return false;
    _katalog.add(b);
    return true;
  }

  bool editBarangKatalog(String id, Barang updatedBarang) {
    final index = _katalog.indexWhere((barang) => barang.id == id);
    if (index == -1) return false;
    _katalog[index] = updatedBarang;
    return true;
  }

  bool hapusBarangKatalog(String id) {
    final index = _katalog.indexWhere((barang) => barang.id == id);
    if (index == -1) return false;
    _katalog.removeAt(index);
    return true;
  }
}
