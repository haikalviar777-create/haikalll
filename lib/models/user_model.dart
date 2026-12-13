enum UserRole { warga, admin }

class UserModel {
  final String id;
  final String name;
  final String email;
  final String nikMasked;
  final String phone;
  final String address;
  final UserRole role;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.nikMasked,
    required this.phone,
    required this.address,
    required this.role,
  });

  UserModel copyWith({
    String? name,
    String? email,
    String? nikMasked,
    String? phone,
    String? address,
    UserRole? role,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      nikMasked: nikMasked ?? this.nikMasked,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      role: role ?? this.role,
    );
  }
}
