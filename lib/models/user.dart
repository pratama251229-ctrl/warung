enum UserRole {
  user,
  admin,
}

class User {
  final String id;
  final String nama;
  final String email;
  final String password; // dalam praktik nyata harus di-hash
  final UserRole role;
  final DateTime createdAt;

  User({
    required this.id,
    required this.nama,
    required this.email,
    required this.password,
    required this.role,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now() {
    if (email.isEmpty) throw ArgumentError('Email tidak boleh kosong');
    if (password.isEmpty) throw ArgumentError('Password tidak boleh kosong');
    if (nama.isEmpty) throw ArgumentError('Nama tidak boleh kosong');
  }

  @override
  String toString() {
    return 'User(id: $id, nama: $nama, email: $email, role: ${role.name})';
  }

  User copyWith({
    String? id,
    String? nama,
    String? email,
    String? password,
    UserRole? role,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.nama == nama &&
        other.email == email &&
        other.role == role;
  }

  @override
  int get hashCode => Object.hash(id, nama, email, role);
}
