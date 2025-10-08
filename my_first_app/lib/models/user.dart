class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? profileImageUrl;
  final List<String> vehicleNumbers;
  final UserRole role;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.profileImageUrl,
    this.vehicleNumbers = const [],
    this.role = UserRole.user,
  });

  bool get isVendor => role == UserRole.vendor;
  bool get isUser => role == UserRole.user;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      profileImageUrl: json['profileImageUrl'],
      vehicleNumbers: List<String>.from(json['vehicleNumbers'] ?? []),
      role: UserRole.values.firstWhere(
        (e) => e.toString() == 'UserRole.${json['role']}',
        orElse: () => UserRole.user,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'profileImageUrl': profileImageUrl,
      'vehicleNumbers': vehicleNumbers,
      'role': role.toString().split('.').last,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profileImageUrl,
    List<String>? vehicleNumbers,
    UserRole? role,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      vehicleNumbers: vehicleNumbers ?? this.vehicleNumbers,
      role: role ?? this.role,
    );
  }
}

enum UserRole {
  user,
  vendor,
}
