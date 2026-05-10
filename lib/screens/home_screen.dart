import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/barang.dart';
import '../providers/auth_provider.dart';
import '../providers/keranjang_provider.dart';
import '../services/toko_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TokoService _tokoService = TokoService();
  String _searchQuery = '';
  String _selectedKategori = 'Semua';

  List<Barang> get _filteredBarang {
    var items = _selectedKategori == 'Semua'
        ? _tokoService.katalog
        : _tokoService.filterKategori(_selectedKategori);
    if (_searchQuery.isNotEmpty) {
      final query = _searchQuery.toLowerCase();
      items = items.where((barang) {
        return barang.nama.toLowerCase().contains(query) || barang.kategori.toLowerCase().contains(query);
      }).toList();
    }
    return items;
  }

  @override
  Widget build(BuildContext context) {
    final keranjang = context.watch<KeranjangProvider>();
    final auth = context.watch<AuthProvider>();

    // Redirect ke login jika belum login
    if (!auth.isLoggedIn) {
      Future.microtask(() {
        Navigator.pushReplacementNamed(context, '/login');
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppConstants.namaToko, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(AppConstants.tagline, style: const TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () => Navigator.pushNamed(context, '/keranjang'),
              ),
              if (keranjang.jumlahItem > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: const Color(AppConstants.warnaAccentOrange),
                    child: Text(
                      keranjang.jumlahItem.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
            ],
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Text('Profil'),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${auth.currentUser?.nama} (${auth.currentUser?.role.name})'),
                    ),
                  );
                },
              ),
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
      ),      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari barang',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: const Color(AppConstants.warnaHijauMuda),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: AppConstants.kategoriBarang.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final kategori = AppConstants.kategoriBarang[index];
                  final active = kategori == _selectedKategori;
                  return ChoiceChip(
                    label: Text(kategori),
                    selected: active,
                    selectedColor: const Color(AppConstants.warnaPrimaryHijau),
                    backgroundColor: const Color(AppConstants.warnaHijauMuda),
                    labelStyle: TextStyle(
                      color: active ? Colors.white : Colors.black87,
                    ),
                    onSelected: (_) => setState(() => _selectedKategori = kategori),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.zero,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.78,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: _filteredBarang.length,
                itemBuilder: (context, index) {
                  final barang = _filteredBarang[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Display image if available, otherwise emoji
                          barang.imagePath != null && barang.imagePath!.isNotEmpty && !kIsWeb
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.file(
                                    File(barang.imagePath!),
                                    height: 60,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: 60,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: const Color(AppConstants.warnaCardBackground),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Center(
                                          child: Text(
                                            barang.emoji,
                                            style: const TextStyle(fontSize: 24),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : Container(
                                  height: 60,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: const Color(AppConstants.warnaCardBackground),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Text(
                                      barang.emoji,
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                  ),
                                ),
                          const SizedBox(height: 8),
                          Text(barang.nama, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(barang.kategori, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          const Spacer(),
                          Text(
                            'Rp ${barang.harga.toStringAsFixed(0)}',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(AppConstants.warnaPrimaryHijau)),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(AppConstants.warnaPrimaryHijau),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              onPressed: () {
                                context.read<KeranjangProvider>().tambahItem(barang);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${barang.nama} ditambahkan ke keranjang'),
                                    duration: const Duration(milliseconds: 800),
                                  ),
                                );
                              },
                              child: const Text('+ Tambah'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(
                child: Text('Total item: ${keranjang.jumlahItem}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(AppConstants.warnaPrimaryHijau),
                ),
                onPressed: () => Navigator.pushNamed(context, '/keranjang'),
                child: const Text('Lihat Keranjang'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
