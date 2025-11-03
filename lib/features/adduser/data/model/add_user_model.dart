import 'package:bee_chem/features/adduser/domain/entity/add_user_entity.dart';

class AddUserModel extends AddUserEntity {
  AddUserModel({
    required super.firstName,
    required super.address,
    required super.contactNumber,
    required super.latitude,
    required super.longitude,
    required super.postcode,
    required super.country,
    required super.state,
    required super.suburb,
    required super.status,
    required super.roleId,
    required super.additionalNotes,
  });

  factory AddUserModel.fromEntity(AddUserEntity entity) {
    return AddUserModel(
      firstName: entity.firstName,
      address: entity.address,
      contactNumber: entity.contactNumber,
      latitude: entity.latitude,
      longitude: entity.longitude,
      postcode: entity.postcode,
      country: entity.country,
      state: entity.state,
      suburb: entity.suburb,
      additionalNotes: entity.additionalNotes,
      status: entity.status,
      roleId: entity.roleId,
    );
  }

  Map<String, String> toJson() {
    return {
      'first_name': firstName,
      'address': address,
      'contact_number': contactNumber,
      'latitude': latitude.toString(),
      "country": country,
      'longitude': longitude.toString(),
      'additional_notes': additionalNotes,
      'postcode': postcode,
      'state': state,
      'suburb': suburb,
      'role_ids': "$roleId",
      'status': status ? '1' : '0',
    };
  }
}
