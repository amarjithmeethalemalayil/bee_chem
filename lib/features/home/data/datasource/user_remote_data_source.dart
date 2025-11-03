import 'dart:convert';
import 'package:bee_chem/core/utils/save_token.dart';
import 'package:bee_chem/features/home/data/model/user_data_model.dart';
import 'package:http/http.dart' as http;
import 'package:fpdart/fpdart.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class UserRemoteDataSource {
  Future<Either<String, List<UserDataModel>>> fetchUsers();
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final http.Client client;
  final SecureStorageHelper secureStorageHelper;

  UserRemoteDataSourceImpl({
    required this.client,
    required this.secureStorageHelper,
  });

  @override
  Future<Either<String, List<UserDataModel>>> fetchUsers() async {
    try {
      final token = await secureStorageHelper.getToken() ?? '';

      final baseUrl = '${dotenv.env['BASE_URL']}personnel-details';
      final response = await client.get(
        Uri.parse(baseUrl),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final List<dynamic> data = jsonResponse['data'] ?? [];
        final users = data.map((e) => UserDataModel.fromJson(e)).toList();
        return Right(users);
      } else if (response.statusCode == 401) {
        return Left('Unauthorized: 401');
      } else {
        return Left('Server error: ${response.statusCode}');
      }
    } catch (e) {
      return Left('Network error: ${e.toString()}');
    }
  }
}
