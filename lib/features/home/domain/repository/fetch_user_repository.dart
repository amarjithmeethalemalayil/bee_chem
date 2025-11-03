import 'package:bee_chem/features/home/domain/entity/user_data_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract class FetchUserRepository {
  Future<Either<String, List<UserDataEntity>>> getUsers();
}
