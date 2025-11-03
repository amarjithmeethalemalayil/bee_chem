import 'package:bee_chem/features/adduser/domain/entity/roles_entity.dart';

class RoleModel extends RolesEntity {
  RoleModel({required super.id, required super.role});

  factory RoleModel.fromJson(Map<String, dynamic> json) {
    return RoleModel(id: json['id'], role: json['role']);
  }
}
