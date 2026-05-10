import 'package:flutter/material.dart';

import '../models/barang.dart';
import '../models/item_belanja.dart';
import '../models/transaksi.dart';
import '../services/keranjang_service.dart';

class KeranjangProvider extends ChangeNotifier {
  final KeranjangService _service = KeranjangService();

  List<ItemBelanja> get items => _service.items;

  int get jumlahItem => _service.jumlahItem;

  double get total => _service.total;

  bool get isEmpty => _service.isEmpty;

  void tambahItem(Barang barang, {int jumlah = 1}) {
    _service.tambahItem(barang, jumlah: jumlah);
    notifyListeners();
  }

  void kurangiItem(String barangId) {
    _service.kurangiItem(barangId);
    notifyListeners();
  }

  void hapusItem(String barangId) {
    _service.hapusItem(barangId);
    notifyListeners();
  }

  void kosongkan() {
    _service.kosongkan();
    notifyListeners();
  }

  Transaksi checkout() {
    final transaksi = _service.checkout();
    notifyListeners();
    return transaksi;
  }
}
