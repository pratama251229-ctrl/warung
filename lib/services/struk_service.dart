import 'package:intl/intl.dart';

import '../constants.dart';
import '../models/transaksi.dart';

class StrukService {
  String generate(Transaksi t) {
    final tanggal = DateFormat('dd/MM/yyyy HH:mm').format(t.tanggal);
    final formatter = NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    final buffer = StringBuffer();
    buffer.writeln('================================');
    buffer.writeln('         ${AppConstants.namaToko}');
    buffer.writeln('   ${AppConstants.alamat}');
    buffer.writeln('================================');
    buffer.writeln('Tgl : $tanggal');
    buffer.writeln('No  : ${t.noTransaksi}');
    buffer.writeln('--------------------------------');

    for (final item in t.items) {
      final subtotal = formatter.format(item.subtotal);
      buffer.writeln('${item.barang.nama} x${item.jumlah}  $subtotal');
    }

    buffer.writeln('--------------------------------');
    buffer.writeln('TOTAL          ${formatter.format(t.total)}');
    buffer.writeln('================================');
    buffer.writeln('   Terima kasih sudah berbelanja!');
    buffer.writeln('================================');
    return buffer.toString();
  }

  bool validasi(Transaksi t) {
    if (t.items.isEmpty) return false;
    if (t.total <= 0) return false;
    for (final item in t.items) {
      if (item.jumlah < 1) return false;
    }
    return true;
  }
}
