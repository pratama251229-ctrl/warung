import 'item_belanja.dart';

class Transaksi {
  final String noTransaksi;
  final List<ItemBelanja> items;
  final DateTime tanggal;

  Transaksi({required List<ItemBelanja> items, DateTime? tanggal})
      : items = List.unmodifiable(items),
        tanggal = tanggal ?? DateTime.now(),
        noTransaksi = _generateNoTrx();

  double get total => items.fold(0, (sum, item) => sum + item.subtotal);

  int get totalItem => items.fold(0, (sum, item) => sum + item.jumlah);

  bool get isValid => total > 0 && items.isNotEmpty;

  static String _generateNoTrx() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final code = timestamp.remainder(1000).toString().padLeft(3, '0');
    return 'TRX-$code';
  }
}
