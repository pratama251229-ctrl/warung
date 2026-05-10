import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/transaksi.dart';
import '../providers/auth_provider.dart';

class StrukScreen extends StatelessWidget {
  const StrukScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transaksi = ModalRoute.of(context)?.settings.arguments as Transaksi?;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Struk Belanja'),
        automaticallyImplyLeading: false,
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text('Logout'),
                onTap: () {
                  context.read<AuthProvider>().logout();
                  Navigator.pushReplacementNamed(context, '/login');
                },
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: transaksi == null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Tidak ada transaksi untuk ditampilkan.'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(AppConstants.warnaPrimaryHijau)),
                      onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
                      child: const Text('Kembali ke Home'),
                    ),
                  ],
                ),
              )
            : Column(
                children: [
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          color: const Color(AppConstants.warnaPrimaryHijau),
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(AppConstants.namaToko, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 4),
                              Text(AppConstants.alamat, style: const TextStyle(color: Color(AppConstants.warnaHijauMuda))),
                            ],
                          ),
                        ),
                        Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Tanggal: ${transaksi.tanggal.day.toString().padLeft(2, '0')}/${transaksi.tanggal.month.toString().padLeft(2, '0')}/${transaksi.tanggal.year} ${transaksi.tanggal.hour.toString().padLeft(2, '0')}:${transaksi.tanggal.minute.toString().padLeft(2, '0')}', style: const TextStyle(fontFamily: 'monospace')),
                              const SizedBox(height: 4),
                              Text('No: ${transaksi.noTransaksi}', style: const TextStyle(fontFamily: 'monospace')),
                              const SizedBox(height: 12),
                              const Divider(),
                              ...transaksi.items.map((item) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(child: Text('${item.barang.nama} x${item.jumlah}', style: const TextStyle(fontFamily: 'monospace'))),
                                      Text('Rp ${item.subtotal.toStringAsFixed(0)}', style: const TextStyle(fontFamily: 'monospace')),
                                    ],
                                  ),
                                );
                              }),
                              const Divider(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('TOTAL', style: TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.bold)),
                                  Text('Rp ${transaksi.total.toStringAsFixed(0)}', style: const TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.bold)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              const Text('Terima kasih sudah berbelanja!', style: TextStyle(fontFamily: 'monospace')),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(AppConstants.warnaPrimaryHijau)),
                      onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
                      child: const Text('Transaksi Baru'),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
