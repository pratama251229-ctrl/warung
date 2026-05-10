import 'package:flutter_test/flutter_test.dart';
import 'package:toko_farhan/models/user.dart';
import 'package:toko_farhan/services/auth_service.dart';

void main() {
  group('Unit Test Authentication', () {
    late AuthService authService;

    setUp(() {
      authService = AuthService();
    });

    test('Login dengan kredensial admin berhasil', () {
      final success = authService.login('admin@tokofarhan.com', 'admin123');
      expect(success, true);
      expect(authService.currentUser?.email, 'admin@tokofarhan.com');
      expect(authService.currentUser?.role, UserRole.admin);
      expect(authService.isAdmin, true);
      print('Unit Test Authentication: PASS - admin login');
    });

    test('Login dengan kredensial user berhasil', () {
      final success = authService.login('user@tokofarhan.com', 'user123');
      expect(success, true);
      expect(authService.currentUser?.email, 'user@tokofarhan.com');
      expect(authService.currentUser?.role, UserRole.user);
      expect(authService.isAdmin, false);
      print('Unit Test Authentication: PASS - user login');
    });

    test('Login dengan email salah gagal', () {
      final success = authService.login('wrong@tokofarhan.com', 'admin123');
      expect(success, false);
      expect(authService.currentUser, null);
      print('Unit Test Authentication: PASS - wrong email login fail');
    });

    test('Login dengan password salah gagal', () {
      final success = authService.login('admin@tokofarhan.com', 'wrongpassword');
      expect(success, false);
      expect(authService.currentUser, null);
      print('Unit Test Authentication: PASS - wrong password login fail');
    });

    test('Logout menghapus currentUser', () {
      authService.login('admin@tokofarhan.com', 'admin123');
      expect(authService.isLoggedIn, true);
      authService.logout();
      expect(authService.isLoggedIn, false);
      expect(authService.currentUser, null);
      print('Unit Test Authentication: PASS - logout');
    });

    test('Register user baru berhasil', () {
      final success = authService.register('User Baru', 'newuser@test.com', 'password123');
      expect(success, true);
      expect(authService.currentUser?.nama, 'User Baru');
      expect(authService.currentUser?.role, UserRole.user);
      print('Unit Test Authentication: PASS - register new user');
    });

    test('Register dengan email duplikat gagal', () {
      authService.register('User 1', 'duplicate@test.com', 'pass123');
      final success = authService.register('User 2', 'duplicate@test.com', 'pass123');
      expect(success, false);
      print('Unit Test Authentication: PASS - duplicate email fail');
    });

    test('Register dengan field kosong gagal', () {
      final success = authService.register('', 'email@test.com', 'password');
      expect(success, false);
      print('Unit Test Authentication: PASS - empty field fail');
    });

    test('Hanya admin yang bisa tambah user', () {
      authService.login('user@tokofarhan.com', 'user123');
      final success = authService.addUser('New Admin', 'admin2@test.com', 'pass123', UserRole.admin);
      expect(success, false);
      print('Unit Test Authentication: PASS - non-admin cannot add user');
    });

    test('Admin bisa tambah user baru', () {
      authService.login('admin@tokofarhan.com', 'admin123');
      final success = authService.addUser('New User', 'newadmin@test.com', 'pass123', UserRole.admin);
      expect(success, true);
      print('Unit Test Authentication: PASS - admin can add user');
    });

    test('Admin bisa update role user', () {
      authService.login('admin@tokofarhan.com', 'admin123');
      final user = authService.allUsers.firstWhere((u) => u.email == 'user@tokofarhan.com');
      final success = authService.updateUserRole(user.id, UserRole.admin);
      expect(success, true);
      final updatedUser = authService.allUsers.firstWhere((u) => u.id == user.id);
      expect(updatedUser.role, UserRole.admin);
      print('Unit Test Authentication: PASS - admin can update user role');
    });

    test('Admin bisa hapus user', () {
      authService.login('admin@tokofarhan.com', 'admin123');
      final initialCount = authService.allUsers.length;
      final userToDelete = authService.allUsers.last;
      final success = authService.deleteUser(userToDelete.id);
      expect(success, true);
      expect(authService.allUsers.length, initialCount - 1);
      print('Unit Test Authentication: PASS - admin can delete user');
    });

    test('User tidak bisa hapus user', () {
      authService.login('user@tokofarhan.com', 'user123');
      final userToDelete = authService.allUsers.firstWhere((u) => u.role == UserRole.admin);
      final success = authService.deleteUser(userToDelete.id);
      expect(success, false);
      print('Unit Test Authentication: PASS - non-admin cannot delete user');
    });
  });
}
