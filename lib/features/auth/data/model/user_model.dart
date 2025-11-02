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

  // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> data = <String, dynamic>{};
  //   data['id'] = id;
  //   data['role_id'] = roleId;
  //   data['role'] = role;
  //   data['first_name'] = firstName;
  //   data['last_name'] = lastName;
  //   data['profile_image_url'] = profileImageUrl;
  //   return data;
  // }
}
