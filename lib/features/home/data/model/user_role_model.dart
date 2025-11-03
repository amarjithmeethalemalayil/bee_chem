import '../../domain/entity/user_role_entity.dart';

class UserRoleModel extends UserRoleEntity {
  const UserRoleModel({required super.id, required super.role});

  factory UserRoleModel.fromJson(Map<String, dynamic> json) {
    return UserRoleModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      role: json['role'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'role': role};
  }

  UserRoleEntity toEntity() => UserRoleEntity(id: id, role: role);
}
