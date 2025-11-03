import '../../domain/entity/user_data_entity.dart';
import 'user_role_model.dart';

class UserDataModel extends UserDataEntity {
  const UserDataModel({
    required super.id,
    required super.firstName,
    super.lastName,
    required super.address,
    super.latitude,
    super.longitude,
    super.suburb,
    super.state,
    super.postcode,
    super.country,
    super.contactNumber,
    super.additionalNotes,
    required super.status,
    required super.roleDetails,
  });

  factory UserDataModel.fromJson(Map<String, dynamic> json) {
    return UserDataModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'],
      address: json['address'] ?? '',
      latitude: json['latitude']?.toString(),
      longitude: json['longitude']?.toString(),
      suburb: json['suburb'],
      state: json['state'],
      postcode: json['postcode'],
      country: json['country'],
      contactNumber: json['contact_number'],
      additionalNotes: json['additional_notes'],
      status: json['status']?.toString() ?? '',
      roleDetails:
          (json['role_details'] as List<dynamic>?)
              ?.map((e) => UserRoleModel.fromJson(e))
              .toList() ??
          [],
    );
  }

  UserDataEntity toEntity() => UserDataEntity(
    id: id,
    firstName: firstName,
    lastName: lastName,
    address: address,
    latitude: latitude,
    longitude: longitude,
    suburb: suburb,
    state: state,
    postcode: postcode,
    country: country,
    contactNumber: contactNumber,
    additionalNotes: additionalNotes,
    status: status,
    roleDetails: roleDetails,
  );
}
