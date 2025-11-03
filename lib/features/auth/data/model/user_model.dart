import 'package:bee_chem/features/auth/domain/entity/user_entity.dart';

class UserModel extends UserEntity {
  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    roleId = json['role_id'];
    role = json['role'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    profileImageUrl = json['profile_image_url'];
  }
}
