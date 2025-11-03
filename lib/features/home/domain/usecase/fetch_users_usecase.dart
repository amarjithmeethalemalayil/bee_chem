import 'package:bee_chem/features/home/domain/entity/user_data_entity.dart';
import 'package:bee_chem/features/home/domain/repository/fetch_user_repository.dart';
import 'package:fpdart/fpdart.dart';

class FetchUsersUsecase {
  final FetchUserRepository repository;

  FetchUsersUsecase(this.repository);

  Future<Either<String, List<UserDataEntity>>> call() async {
    return await repository.getUsers();
  }
}
