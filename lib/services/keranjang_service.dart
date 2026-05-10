import 'package:flutter/foundation.dart';

import '../models/barang.dart';
import '../models/item_belanja.dart';
import '../models/transaksi.dart';

class KeranjangService extends ChangeNotifier {
  final List<ItemBelanja> _items = [];

  List<ItemBelanja> get items => List.unmodifiable(_items);

  int get jumlahItem => _items.fold(0, (sum, item) => sum + item.jumlah);

  double get total => _items.fold(0, (sum, item) => sum + item.subtotal);

  bool get isEmpty => _items.isEmpty;

  void tambahItem(Barang barang, {int jumlah = 1}) {
    if (jumlah < 1) return;
    final index = _items.indexWhere((item) => item.barang.id == barang.id);
    if (index >= 0) {
      _items[index].jumlah += jumlah;
    } else {
      _items.add(ItemBelanja(barang: barang, jumlah: jumlah));
    }
    notifyListeners();
  }

  void kurangiItem(String barangId) {
    final index = _items.indexWhere((item) => item.barang.id == barangId);
    if (index < 0) return;
    final item = _items[index];
    if (item.jumlah > 1) {
      item.jumlah -= 1;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void hapusItem(String barangId) {
    _items.removeWhere((item) => item.barang.id == barangId);
    notifyListeners();
  }

  void kosongkan() {
    _items.clear();
    notifyListeners();
  }

  Transaksi checkout() {
    final transaksi = Transaksi(items: _items.map((item) => ItemBelanja(barang: item.barang, jumlah: item.jumlah)).toList());
    kosongkan();
    return transaksi;
  }
}
