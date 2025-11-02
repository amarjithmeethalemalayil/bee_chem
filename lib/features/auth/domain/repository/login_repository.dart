import 'package:bee_chem/features/auth/domain/entity/user_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class LoginRepository {
  Future<Either<String, UserEntity>> login(String email, String password);
}
