import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:toko_farhan/models/transaksi.dart';
import 'package:toko_farhan/services/keranjang_service.dart';
import 'package:toko_farhan/services/struk_service.dart';
import 'package:toko_farhan/services/toko_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Integration Test Toko', () {
    testWidgets('Alur lengkap: input barang → keranjang → total → struk', (tester) async {
      final tokoService = TokoService();
      expect(tokoService.katalog.isNotEmpty, true);

      final berasList = tokoService.cariBarang('Beras');
      expect(berasList.isNotEmpty, true);
      final beras = berasList.first;

      final keranjang = KeranjangService();
      keranjang.tambahItem(beras, jumlah: 2);

      final telur = tokoService.katalog.firstWhere((b) => b.nama.contains('Telur'));
      keranjang.tambahItem(telur, jumlah: 1);

      expect(keranjang.jumlahItem, 3);
      expect(keranjang.total, greaterThan(0));

      final transaksi = keranjang.checkout();
      expect(transaksi.isValid, true);
      expect(transaksi.total, greaterThan(0));
      expect(keranjang.isEmpty, true);

      final struk = StrukService().generate(transaksi);
      expect(struk, contains('TOKO FARHAN'));
      expect(struk, contains('TOTAL'));
      expect(struk, contains('Beras'));

      expect(StrukService().validasi(transaksi), true);
      print('Integration Test Toko: PASS');
    });

    testWidgets('Transaksi kosong tidak valid', (tester) async {
      final t = Transaksi(items: []);
      expect(StrukService().validasi(t), false);
      print('Integration Test Toko: PASS - transaksi kosong invalid');
    });

    testWidgets('Filter kategori berfungsi', (tester) async {
      final tokoService = TokoService();
      final sayur = tokoService.filterKategori('Sayur');
      expect(sayur.every((b) => b.kategori == 'Sayur'), true);
      print('Integration Test Toko: PASS - filter kategori');
    });
  });
}
