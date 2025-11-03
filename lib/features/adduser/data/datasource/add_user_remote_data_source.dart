import 'dart:convert';

import 'package:bee_chem/core/utils/save_token.dart';
import 'package:bee_chem/features/adduser/data/model/add_user_model.dart';
import 'package:bee_chem/features/adduser/data/model/role_model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;

abstract interface class AddUserRemoteDataSource {
  Future<Either<String, List<RoleModel>>> fetchRoles();
  Future<Either<String, bool>> addUser({required AddUserModel user});
}

class AddUserRemoteDataSourceImpl implements AddUserRemoteDataSource {
  final http.Client client;
  final SecureStorageHelper secureStorageHelper;

  AddUserRemoteDataSourceImpl({
    required this.client,
    required this.secureStorageHelper,
  });

  @override
  Future<Either<String, List<RoleModel>>> fetchRoles() async {
    final token = await secureStorageHelper.getToken() ?? '';
    final baseUrl = '${dotenv.env['BASE_URL']}roles/apiary-roles';
    final url = Uri.parse(baseUrl);
    try {
      final response = await client.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        final roles = jsonList.map((e) => RoleModel.fromJson(e)).toList();
        return Right(roles);
      } else {
        return Left('Failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      return Left('Error fetching roles: $e');
    }
  }

  @override
  Future<Either<String, bool>> addUser({required AddUserModel user}) async {
    final token = await secureStorageHelper.getToken() ?? '';
    final baseUrl = '${dotenv.env['BASE_URL']}personnel-details/add';
    if (token.isEmpty) {
      return const Left("Token is empty. Please login again.");
    }
    var request = http.MultipartRequest('POST', Uri.parse(baseUrl));
    request.headers['Authorization'] = 'Bearer $token';
    request.fields.addAll(user.toJson());
    try {
      final response = await request.send();
      final respStr = await response.stream.bytesToString();
      if (response.statusCode == 200 || response.statusCode == 201) {
        return const Right(true);
      } else {
        String message;
        try {
          final data = jsonDecode(respStr);
          message = data['message'] ?? 'Failed to add user';
        } catch (_) {
          message = 'Failed to add user';
        }
        return Left(message);
      }
    } catch (e) {
      return Left('Exception occurred: $e');
    }
  }
}
