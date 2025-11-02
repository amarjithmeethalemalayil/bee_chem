import 'package:bee_chem/features/auth/data/model/user_model.dart';

class UserResponseModel {
  bool? status;
  String? accessToken;
  String? refreshToken;
  double? expiresInSec;
  UserModel? user;

  UserResponseModel({
    this.status,
    this.accessToken,
    this.refreshToken,
    this.expiresInSec,
    this.user,
  });

  UserResponseModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    accessToken = json['access_token'];
    refreshToken = json['refresh_token'];
    expiresInSec = (json['expires_in_sec'] is int)
        ? (json['expires_in_sec'] as int).toDouble()
        : json['expires_in_sec'];
    user = json['user'] != null ? UserModel.fromJson(json['user']) : null;
  }
}
