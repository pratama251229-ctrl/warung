import 'package:flutter_test/flutter_test.dart';
import 'package:toko_farhan/models/barang.dart';
import 'package:toko_farhan/models/item_belanja.dart';

void main() {
  group('Unit Test Input Barang', () {
    test('barang valid dibuat dengan benar', () {
      final b = Barang(id: 'T1', nama: 'Beras', harga: 65000, satuan: 'pcs', kategori: 'Sembako', emoji: '🌾');
      expect(b.nama, 'Beras');
      expect(b.harga, 65000);
      print('Unit Test Input Barang: PASS - barang valid');
    });

    test('harga negatif ditolak', () {
      expect(
        () => Barang(id: 'T2', nama: 'Gula', harga: -1000, satuan: 'pcs', kategori: 'Sembako', emoji: '🫙'),
        throwsArgumentError,
      );
      print('Unit Test Input Barang: PASS - harga negatif ditolak');
    });

    test('nama kosong ditolak', () {
      expect(
        () => Barang(id: 'T3', nama: '', harga: 5000, satuan: 'pcs', kategori: 'Sembako', emoji: '🧂'),
        throwsArgumentError,
      );
      print('Unit Test Input Barang: PASS - nama kosong ditolak');
    });

    test('jumlah item nol ditolak', () {
      final b = Barang(id: 'T4', nama: 'Telur', harga: 28000, satuan: 'pcs', kategori: 'Sembako', emoji: '🥚');
      expect(() => ItemBelanja(barang: b, jumlah: 0), throwsArgumentError);
      print('Unit Test Input Barang: PASS - jumlah 0 ditolak');
    });

    test('subtotal dihitung dengan benar', () {
      final b = Barang(id: 'T5', nama: 'Beras', harga: 65000, satuan: 'pcs', kategori: 'Sembako', emoji: '🌾');
      final item = ItemBelanja(barang: b, jumlah: 3);
      expect(item.subtotal, 195000);
      print('Unit Test Input Barang: PASS - subtotal benar');
    });
  });
}
