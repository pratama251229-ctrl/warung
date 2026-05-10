import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../constants.dart';
import '../models/barang.dart';
import '../models/user.dart';
import '../providers/auth_provider.dart';
import '../services/image_service.dart';
import '../services/toko_service.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  authProvider.currentUser?.nama ?? 'Admin',
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
                ),
                Text(
                  'Admin',
                  style: const TextStyle(fontSize: 8, color: Colors.white70),
                ),
              ],
            ),
          ),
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
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Dashboard', icon: Icon(Icons.dashboard)),
            Tab(text: 'Kelola User', icon: Icon(Icons.people)),
            Tab(text: 'Kelola Barang', icon: Icon(Icons.inventory)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildDashboard(context, authProvider),
          _buildUserManagement(context, authProvider),
          _buildProductManagement(context),
        ],
      ),
    );
  }

  Widget _buildDashboard(BuildContext context, AuthProvider authProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Info Admin',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text('Nama: ${authProvider.currentUser?.nama}'),
                  const SizedBox(height: 8),
                  Text('Email: ${authProvider.currentUser?.email}'),
                  const SizedBox(height: 8),
                  Text('Role: Admin'),
                  const SizedBox(height: 8),
                  Text('User Terdaftar: ${authProvider.allUsers.length}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Statistik User',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(AppConstants.warnaPrimaryHijau),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Text(
                                authProvider.allUsers
                                    .where((u) => u.role == UserRole.admin)
                                    .length
                                    .toString(),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Admin',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Text(
                                authProvider.allUsers
                                    .where((u) => u.role == UserRole.user)
                                    .length
                                    .toString(),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'User',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserManagement(BuildContext context, AuthProvider authProvider) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(AppConstants.warnaPrimaryHijau),
              ),
              icon: const Icon(Icons.add),
              label: const Text('Tambah User Baru'),
              onPressed: () => _showAddUserDialog(context, authProvider),
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: authProvider.allUsers.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final user = authProvider.allUsers[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user.nama,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(user.email, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: user.role == UserRole.admin
                                    ? const Color(AppConstants.warnaPrimaryHijau)
                                    : Colors.blue,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                user.role == UserRole.admin ? 'Admin' : 'User',
                                style: const TextStyle(color: Colors.white, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              icon: const Icon(Icons.edit),
                              label: const Text('Edit Role'),
                              onPressed: () => _showEditRoleDialog(context, user, authProvider),
                            ),
                            const SizedBox(width: 8),
                            if (user.id != authProvider.currentUser?.id)
                              TextButton.icon(
                                icon: const Icon(Icons.delete),
                                label: const Text('Hapus'),
                                onPressed: () => _showDeleteConfirmation(context, user, authProvider),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddUserDialog(BuildContext context, AuthProvider authProvider) {
    final namaController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    UserRole selectedRole = UserRole.user;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Tambah User Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordController,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                ),
                const SizedBox(height: 12),
                DropdownButton<UserRole>(
                  value: selectedRole,
                  isExpanded: true,
                  items: UserRole.values.map((role) {
                    return DropdownMenuItem(
                      value: role,
                      child: Text(role == UserRole.admin ? 'Admin' : 'User'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => selectedRole = value);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final success = authProvider.addUser(
                  namaController.text,
                  emailController.text,
                  passwordController.text,
                  selectedRole,
                );

                if (success) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('User berhasil ditambahkan')),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Gagal menambahkan user')),
                  );
                }
              },
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditRoleDialog(BuildContext context, User user, AuthProvider authProvider) {
    UserRole selectedRole = user.role;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Edit Role - ${user.nama}'),
          content: DropdownButton<UserRole>(
            value: selectedRole,
            isExpanded: true,
            items: UserRole.values.map((role) {
              return DropdownMenuItem(
                value: role,
                child: Text(role == UserRole.admin ? 'Admin' : 'User'),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) setState(() => selectedRole = value);
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                authProvider.updateUserRole(user.id, selectedRole);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Role berhasil diubah')),
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, User user, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus User'),
        content: Text('Apakah Anda yakin ingin menghapus user "${user.nama}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              authProvider.deleteUser(user.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('User berhasil dihapus')),
              );
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductImage(Barang barang) {
    if (barang.imagePath == null || barang.imagePath!.isEmpty) {
      return Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          color: const Color(AppConstants.warnaCardBackground),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            barang.emoji,
            style: const TextStyle(fontSize: 20),
          ),
        ),
      );
    }

    try {
      if (ImageService.isBase64Image(barang.imagePath!)) {
        // Handle base64 image for web
        final bytes = ImageService.decodeBase64Image(barang.imagePath!);
        if (bytes != null) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.memory(
              bytes,
              height: 50,
              width: 50,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => _buildEmojiContainer(barang),
            ),
          );
        }
      } else {
        // Handle file path for mobile/desktop
        if (kIsWeb) {
          return _buildEmojiContainer(barang);
        }
        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            File(barang.imagePath!),
            height: 50,
            width: 50,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _buildEmojiContainer(barang),
          ),
        );
      }
    } catch (e) {
      print('Error loading image: $e');
      return _buildEmojiContainer(barang);
    }

    return _buildEmojiContainer(barang);
  }

  Widget _buildEmojiContainer(Barang barang) {
    return Container(
      height: 50,
      width: 50,
      decoration: BoxDecoration(
        color: const Color(AppConstants.warnaCardBackground),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          barang.emoji,
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }

  Widget _buildDialogImagePreview(String? imagePath) {
    if (imagePath == null || imagePath.isEmpty) {
      return const Icon(Icons.image, size: 40, color: Colors.grey);
    }
    
    try {
      if (ImageService.isBase64Image(imagePath)) {
        final bytes = ImageService.decodeBase64Image(imagePath);
        if (bytes != null) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.memory(
              bytes,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.broken_image, size: 40, color: Colors.grey),
            ),
          );
        }
      } else {
        if (!kIsWeb && File(imagePath).existsSync()) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.file(
              File(imagePath),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.broken_image, size: 40, color: Colors.grey),
            ),
          );
        }
      }
    } catch (e) {
      print('Error loading image preview: $e');
    }
    return const Icon(Icons.image, size: 40, color: Colors.grey);
  }

  Widget _buildProductManagement(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(AppConstants.warnaPrimaryHijau),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.add),
              label: const Text('Tambah Barang Baru'),
              onPressed: () => _showAddProductDialog(context),
            ),
            const SizedBox(height: 16),
            Text(
              'Total Barang: ${TokoService().katalog.length}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(AppConstants.warnaTextDark),
              ),
            ),
            const SizedBox(height: 16),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: TokoService().katalog.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final barang = TokoService().katalog[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            // Display image if available, otherwise emoji
                            _buildProductImage(barang),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    barang.nama,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                      color: Color(AppConstants.warnaTextDark),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'ID: ${barang.id}',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Color(AppConstants.warnaTextLight),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(AppConstants.warnaAccentOrange),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                barang.kategori,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rp ${barang.harga.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(AppConstants.warnaPrimaryHijau),
                                  ),
                                ),
                                Text(
                                  'per ${barang.satuan}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(AppConstants.warnaTextLight),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Stok: ${barang.stok}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color(AppConstants.warnaTextDark),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Color(AppConstants.warnaAccentOrange)),
                                  onPressed: () => _showEditProductDialog(context, barang),
                                  tooltip: 'Edit Barang',
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Color(AppConstants.warnaError)),
                                  onPressed: () => _showDeleteProductConfirmation(context, barang),
                                  tooltip: 'Hapus Barang',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddProductDialog(BuildContext context) {
    final idController = TextEditingController();
    final namaController = TextEditingController();
    final hargaController = TextEditingController();
    final satuanController = TextEditingController();
    final emojiController = TextEditingController();
    final stokController = TextEditingController(text: '0');
    String selectedKategori = AppConstants.kategoriBarang[1]; // Default to first category after 'Semua'
    String? selectedImagePath;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Tambah Barang Baru'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: idController,
                  decoration: const InputDecoration(labelText: 'ID Barang (contoh: BRG011)'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama Barang'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: hargaController,
                  decoration: const InputDecoration(labelText: 'Harga (Rp)'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: satuanController,
                  decoration: const InputDecoration(labelText: 'Satuan (pcs, kg, liter, dll)'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: stokController,
                  decoration: const InputDecoration(labelText: 'Stok Awal'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emojiController,
                  decoration: const InputDecoration(labelText: 'Emoji (contoh: 🍎)'),
                ),
                const SizedBox(height: 12),
                // Image picker section
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const Text('Gambar Produk', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      if (kIsWeb)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.orange[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '📱 Upload gambar hanya tersedia di aplikasi mobile/desktop.\nGunakan emoji untuk menampilkan produk di web.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.orange),
                          ),
                        )
                      else ...[
                        if (selectedImagePath != null)
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey[200],
                            ),
                            child: _buildDialogImagePreview(selectedImagePath),
                          )
                        else
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.image, size: 40, color: Colors.grey),
                          ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  final imagePath = await ImageService.pickImageFromGallery();
                                  if (imagePath != null) {
                                    setState(() => selectedImagePath = imagePath);
                                  }
                                },
                                icon: const Icon(Icons.photo_library),
                                label: const Text('Galeri'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(AppConstants.warnaAccentOrange),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  final imagePath = await ImageService.pickImageFromCamera();
                                  if (imagePath != null) {
                                    setState(() => selectedImagePath = imagePath);
                                  }
                                },
                                icon: const Icon(Icons.camera_alt),
                                label: const Text('Kamera'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(AppConstants.warnaAccentOrange),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (selectedImagePath != null)
                          TextButton(
                            onPressed: () => setState(() => selectedImagePath = null),
                            child: const Text('Hapus Gambar', style: TextStyle(color: Colors.red)),
                          ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButton<String>(
                  value: selectedKategori,
                  isExpanded: true,
                  items: AppConstants.kategoriBarang.where((k) => k != 'Semua').map((kategori) {
                    return DropdownMenuItem(
                      value: kategori,
                      child: Text(kategori),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => selectedKategori = value);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(AppConstants.warnaPrimaryHijau),
              ),
              onPressed: () {
                try {
                  final harga = double.parse(hargaController.text.replaceAll('.', ''));
                  final stok = int.parse(stokController.text.trim());
                  final barang = Barang(
                    id: idController.text.trim(),
                    nama: namaController.text.trim(),
                    harga: harga,
                    satuan: satuanController.text.trim(),
                    kategori: selectedKategori,
                    emoji: emojiController.text.trim(),
                    imagePath: selectedImagePath,
                    stok: stok,
                  );

                  final success = TokoService().tambahBarangKatalog(barang);

                  if (success) {
                    Navigator.pop(context);
                    setState(() {}); // Refresh the UI
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Barang berhasil ditambahkan')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('ID barang sudah ada')),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Data tidak valid')),
                  );
                }
              },
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditProductDialog(BuildContext context, Barang barang) {
    final namaController = TextEditingController(text: barang.nama);
    final hargaController = TextEditingController(text: barang.harga.toString());
    final satuanController = TextEditingController(text: barang.satuan);
    final emojiController = TextEditingController(text: barang.emoji);
    final stokController = TextEditingController(text: barang.stok.toString());
    String selectedKategori = barang.kategori;
    String? selectedImagePath = barang.imagePath;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Edit Barang - ${barang.nama}'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaController,
                  decoration: const InputDecoration(labelText: 'Nama Barang'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: hargaController,
                  decoration: const InputDecoration(labelText: 'Harga (Rp)'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: satuanController,
                  decoration: const InputDecoration(labelText: 'Satuan'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: stokController,
                  decoration: const InputDecoration(labelText: 'Stok'),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emojiController,
                  decoration: const InputDecoration(labelText: 'Emoji'),
                ),
                const SizedBox(height: 12),
                // Image picker section
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const Text('Gambar Produk', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      if (kIsWeb)
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.orange[100],
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            '📱 Upload gambar hanya tersedia di aplikasi mobile/desktop.\nGunakan emoji untuk menampilkan produk di web.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.orange),
                          ),
                        )
                      else ...[
                        if (selectedImagePath != null)
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey[200],
                            ),
                            child: _buildDialogImagePreview(selectedImagePath),
                          )
                        else
                          Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(Icons.image, size: 40, color: Colors.grey),
                          ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  final imagePath = await ImageService.pickImageFromGallery();
                                  if (imagePath != null) {
                                    setState(() => selectedImagePath = imagePath);
                                  }
                                },
                                icon: const Icon(Icons.photo_library),
                                label: const Text('Galeri'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(AppConstants.warnaAccentOrange),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () async {
                                  final imagePath = await ImageService.pickImageFromCamera();
                                  if (imagePath != null) {
                                    setState(() => selectedImagePath = imagePath);
                                  }
                                },
                                icon: const Icon(Icons.camera_alt),
                                label: const Text('Kamera'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(AppConstants.warnaAccentOrange),
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (selectedImagePath != null)
                          TextButton(
                            onPressed: () => setState(() => selectedImagePath = null),
                            child: const Text('Hapus Gambar', style: TextStyle(color: Colors.red)),
                          ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButton<String>(
                  value: selectedKategori,
                  isExpanded: true,
                  items: AppConstants.kategoriBarang.where((k) => k != 'Semua').map((kategori) {
                    return DropdownMenuItem(
                      value: kategori,
                      child: Text(kategori),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) setState(() => selectedKategori = value);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(AppConstants.warnaAccentOrange),
              ),
              onPressed: () {
                try {
                  final harga = double.parse(hargaController.text.replaceAll('.', ''));
                  final stok = int.parse(stokController.text.trim());
                  final updatedBarang = Barang(
                    id: barang.id, // Keep the same ID
                    nama: namaController.text.trim(),
                    harga: harga,
                    satuan: satuanController.text.trim(),
                    kategori: selectedKategori,
                    emoji: emojiController.text.trim(),
                    imagePath: selectedImagePath,
                    stok: stok,
                  );

                  final success = TokoService().editBarangKatalog(barang.id, updatedBarang);

                  if (success) {
                    Navigator.pop(context);
                    setState(() {}); // Refresh the UI
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Barang berhasil diupdate')),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Gagal mengupdate barang')),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Data tidak valid')),
                  );
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteProductConfirmation(BuildContext context, Barang barang) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Barang'),
        content: Text('Apakah Anda yakin ingin menghapus "${barang.nama}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(AppConstants.warnaError)),
            onPressed: () {
              final success = TokoService().hapusBarangKatalog(barang.id);

              if (success) {
                Navigator.pop(context);
                setState(() {}); // Refresh the UI
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Barang berhasil dihapus')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Gagal menghapus barang')),
                );
              }
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
