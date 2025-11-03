import 'package:bee_chem/features/home/domain/entity/user_role_entity.dart';

class UserDataEntity {
  final int id;
  final String firstName;
  final String? lastName;
  final String address;
  final String? latitude;
  final String? longitude;
  final String? suburb;
  final String? state;
  final String? postcode;
  final String? country;
  final String? contactNumber;
  final String? additionalNotes;
  final String status;
  final List<UserRoleEntity> roleDetails;

  const UserDataEntity({
    required this.id,
    required this.firstName,
    this.lastName,
    required this.address,
    this.latitude,
    this.longitude,
    this.suburb,
    this.state,
    this.postcode,
    this.country,
    this.contactNumber,
    this.additionalNotes,
    required this.status,
    required this.roleDetails,
  });
}
