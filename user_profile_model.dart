// lib/shared/models/user_profile_model.dart
// Modelo do perfil do usuário (sincronizado com tabela `profiles` no Supabase)

class UserProfileModel {
  final String id;           // UUID igual ao auth.users.id
  final String? fullName;
  final String? avatarUrl;
  final String? phone;
  final String? city;
  final String? state;
  final String role;         // donor / volunteer / ngo_admin
  final DateTime createdAt;

  const UserProfileModel({
    required this.id,
    this.fullName,
    this.avatarUrl,
    this.phone,
    this.city,
    this.state,
    required this.role,
    required this.createdAt,
  });

  String get displayName => fullName ?? 'Usuário';

  String get initials {
    if (fullName == null || fullName!.isEmpty) return 'U';
    final parts = fullName!.trim().split(' ');
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  String get roleLabel {
    switch (role) {
      case 'donor':      return 'Doador';
      case 'volunteer':  return 'Voluntário';
      case 'ngo_admin':  return 'Admin de ONG';
      default:           return 'Usuário';
    }
  }

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      UserProfileModel(
        id:         json['id'] as String,
        fullName:   json['full_name'] as String?,
        avatarUrl:  json['avatar_url'] as String?,
        phone:      json['phone'] as String?,
        city:       json['city'] as String?,
        state:      json['state'] as String?,
        role:       json['role'] as String? ?? 'donor',
        createdAt:  DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
    'id':         id,
    'full_name':  fullName,
    'avatar_url': avatarUrl,
    'phone':      phone,
    'city':       city,
    'state':      state,
    'role':       role,
    'created_at': createdAt.toIso8601String(),
  };

  UserProfileModel copyWith({
    String? id, String? fullName, String? avatarUrl, String? phone,
    String? city, String? state, String? role, DateTime? createdAt,
  }) => UserProfileModel(
    id:         id ?? this.id,
    fullName:   fullName ?? this.fullName,
    avatarUrl:  avatarUrl ?? this.avatarUrl,
    phone:      phone ?? this.phone,
    city:       city ?? this.city,
    state:      state ?? this.state,
    role:       role ?? this.role,
    createdAt:  createdAt ?? this.createdAt,
  );
}
