import 'package:flutter_test/flutter_test.dart';
import 'package:toko_farhan/models/barang.dart';
import 'package:toko_farhan/models/item_belanja.dart';
import 'package:toko_farhan/models/transaksi.dart';
import 'package:toko_farhan/services/struk_service.dart';

void main() {
  late Barang beras, telur, gula;

  setUp(() {
    beras = Barang(id: 'B1', nama: 'Beras 5kg', harga: 65000, satuan: 'pcs', kategori: 'Sembako', emoji: '🌾');
    telur = Barang(id: 'B2', nama: 'Telur 1kg', harga: 28000, satuan: 'pcs', kategori: 'Sembako', emoji: '🥚');
    gula = Barang(id: 'B3', nama: 'Gula Pasir', harga: 15000, satuan: 'pcs', kategori: 'Sembako', emoji: '🫙');
  });

  group('Unit Test Total Belanja', () {
    test('total satu item dihitung benar', () {
      final t = Transaksi(items: [ItemBelanja(barang: beras, jumlah: 2)]);
      expect(t.total, 130000);
      print('Unit Test Total Belanja: PASS - satu item');
    });

    test('total banyak item dihitung benar', () {
      final t = Transaksi(items: [
        ItemBelanja(barang: beras, jumlah: 2),
        ItemBelanja(barang: telur, jumlah: 1),
        ItemBelanja(barang: gula, jumlah: 3),
      ]);
      expect(t.total, 203000);
      print('Unit Test Total Belanja: PASS - banyak item');
    });

    test('transaksi kosong total nol', () {
      final t = Transaksi(items: []);
      expect(t.total, 0);
      expect(t.isValid, false);
      print('Unit Test Total Belanja: PASS - transaksi kosong');
    });

    test('struk mengandung kata TOTAL dan nama toko', () {
      final t = Transaksi(items: [ItemBelanja(barang: beras, jumlah: 1)]);
      final struk = StrukService().generate(t);
      expect(struk, contains('TOTAL'));
      expect(struk, contains('TOKO FARHAN'));
      print('Unit Test Total Belanja: PASS - format struk benar');
    });

    test('total tidak boleh negatif', () {
      final t = Transaksi(items: [ItemBelanja(barang: beras, jumlah: 1)]);
      expect(t.total, greaterThanOrEqualTo(0));
      print('Unit Test Total Belanja: PASS - total tidak negatif');
    });

    test('validasi transaksi kosong gagal', () {
      final t = Transaksi(items: []);
      expect(StrukService().validasi(t), false);
      print('Unit Test Total Belanja: PASS - validasi transaksi kosong');
    });
  });
}
