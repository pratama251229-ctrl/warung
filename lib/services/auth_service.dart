import '../models/user.dart';

class AuthService {
  static final List<User> _users = [
    User(
      id: 'U001',
      nama: 'Admin Toko',
      email: 'admin@tokofarhan.com',
      password: 'admin123',
      role: UserRole.admin,
    ),
    User(
      id: 'U002',
      nama: 'Pembeli Reguler',
      email: 'user@tokofarhan.com',
      password: 'user123',
      role: UserRole.user,
    ),
  ];

  User? _currentUser;

  User? get currentUser => _currentUser;

  bool get isLoggedIn => _currentUser != null;

  bool get isAdmin => _currentUser?.role == UserRole.admin;

  List<User> get allUsers => List.unmodifiable(_users);

  /// Login dengan email dan password
  bool login(String email, String password) {
    try {
      final user = _users.firstWhere(
        (u) => u.email == email && u.password == password,
      );
      _currentUser = user;
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Logout
  void logout() {
    _currentUser = null;
  }

  /// Register user baru (hanya role user)
  bool register(String nama, String email, String password) {
    if (_users.any((u) => u.email == email)) {
      return false; // Email sudah terdaftar
    }
    if (nama.isEmpty || email.isEmpty || password.isEmpty) {
      return false;
    }

    final newUser = User(
      id: 'U${_users.length + 1}',
      nama: nama,
      email: email,
      password: password,
      role: UserRole.user,
    );
    _users.add(newUser);
    _currentUser = newUser;
    return true;
  }

  /// Tambah user baru dengan role (hanya untuk admin)
  bool addUser(String nama, String email, String password, UserRole role) {
    if (!isAdmin) return false;
    if (_users.any((u) => u.email == email)) return false;

    final newUser = User(
      id: 'U${_users.length + 1}',
      nama: nama,
      email: email,
      password: password,
      role: role,
    );
    _users.add(newUser);
    return true;
  }

  /// Hapus user (hanya untuk admin)
  bool deleteUser(String userId) {
    if (!isAdmin) return false;
    _users.removeWhere((u) => u.id == userId);
    return true;
  }

  /// Update role user (hanya untuk admin)
  bool updateUserRole(String userId, UserRole newRole) {
    if (!isAdmin) return false;
    final index = _users.indexWhere((u) => u.id == userId);
    if (index < 0) return false;

    _users[index] = _users[index].copyWith(role: newRole);
    return true;
  }
}
