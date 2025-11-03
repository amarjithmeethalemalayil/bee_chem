class AddUserEntity {
  final String firstName;
  final String address;
  final String contactNumber;
  final String latitude;
  final String longitude;
  final String postcode;
  final String state;
  final String country;
  final String suburb;
  final String additionalNotes;
  final int roleId;
  final bool status;

  AddUserEntity({
    required this.firstName,
    required this.address,
    required this.contactNumber,
    required this.latitude,
    required this.longitude,
    required this.postcode,
    required this.state,
    required this.suburb,
    required this.country,
    required this.additionalNotes,
    required this.roleId,
    required this.status,
  });
}
