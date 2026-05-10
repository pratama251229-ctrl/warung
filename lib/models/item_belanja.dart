import 'package:intl/intl.dart';

import 'barang.dart';

class ItemBelanja {
  final Barang barang;
  int jumlah;

  ItemBelanja({required this.barang, required this.jumlah}) {
    if (jumlah < 1) {
      throw ArgumentError('Jumlah minimal 1');
    }
  }

  double get subtotal => barang.harga * jumlah;

  String get subtotalFormatted {
    final formatter = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatter.format(subtotal);
  }
}
