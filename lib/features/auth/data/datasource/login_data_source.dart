import 'dart:convert';
import 'package:bee_chem/features/auth/data/model/user_response_model.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;

abstract interface class LoginDataSource {
  Future<Either<String, UserResponseModel>> login(
    String email,
    String password,
  );
}

class LoginDataSourceImpl implements LoginDataSource {
  final http.Client client;

  LoginDataSourceImpl({required this.client});

  @override
  Future<Either<String, UserResponseModel>> login(
    String email,
    String password,
  ) async {
    final url = dotenv.env['BASE_URL'];
    final baseUrl = '${url}login';
    final myUrl = Uri.parse(baseUrl);
    final headers = {'Accept': 'application/json'};
    final body = {'email': email, 'password': password, 'mob_user': '1'};
    try {
      final response = await client.post(myUrl, headers: headers, body: body);
      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final user = UserResponseModel.fromJson(jsonResponse);
        return Right(user);
      } else {
        final jsonResponse = jsonDecode(response.body);
        final message = jsonResponse['message'] ?? 'Login failed';
        return Left(message);
      }
    } catch (e) {
      return Left('Login error: $e');
    }
  }
}
