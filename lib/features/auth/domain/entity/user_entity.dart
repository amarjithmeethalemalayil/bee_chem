class UserEntity {
  int? id;
  String? accessToken;
  String? roleId;
  String? role;
  String? firstName;
  String? lastName;
  String? profileImageUrl;

  UserEntity({
    this.id,
    this.accessToken,
    this.roleId,
    this.role,
    this.firstName,
    this.lastName,
    this.profileImageUrl,
  });
}
