import 'package:bee_chem/features/auth/domain/entity/user_entity.dart';
import 'package:bee_chem/features/auth/domain/repository/login_repository.dart';
import 'package:fpdart/fpdart.dart';

class LoginUseCase {
  final LoginRepository repository;

  LoginUseCase({required this.repository});

  Future<Either<String, UserEntity>> call(String email, String password) async {
    return await repository.login(email, password);
  }
}
