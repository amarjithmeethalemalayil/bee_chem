import 'package:bee_chem/features/adduser/domain/entity/roles_entity.dart';
import 'package:bee_chem/features/adduser/domain/repository/add_user_repository.dart';
import 'package:fpdart/fpdart.dart';

class FetchRolesUsecase {
  final AddUserRepository repository;

  FetchRolesUsecase(this.repository);

  Future<Either<String, List<RolesEntity>>> call() async {
    return await repository.fetchRoles();
  }
}
