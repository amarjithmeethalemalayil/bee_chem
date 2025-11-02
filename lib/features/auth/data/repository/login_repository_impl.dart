import 'package:bee_chem/features/auth/data/datasource/login_data_source.dart';
import 'package:bee_chem/features/auth/data/model/user_response_model.dart';
import 'package:bee_chem/features/auth/domain/entity/user_entity.dart';
import 'package:bee_chem/features/auth/domain/repository/login_repository.dart';
import 'package:fpdart/fpdart.dart';

class LoginRepositoryImpl implements LoginRepository {
  final LoginDataSource dataSource;

  LoginRepositoryImpl({required this.dataSource});

  @override
  Future<Either<String, UserEntity>> login(
    String email,
    String password,
  ) async {
    final result = await dataSource.login(email, password);
    return result.map((UserResponseModel model) {
      final user = model.user;
      return UserEntity(
        id: user?.id,
        roleId: user?.roleId,
        role: user?.role,
        firstName: user?.firstName,
        lastName: user?.lastName,
        profileImageUrl: user?.profileImageUrl,
        accessToken: model.accessToken,
      );
    });
  }
}
