import 'package:bee_chem/features/adduser/domain/entity/add_user_entity.dart';
import 'package:bee_chem/features/adduser/domain/repository/add_user_repository.dart';
import 'package:fpdart/fpdart.dart';

class AddUserUseCase {
  final AddUserRepository repository;

  AddUserUseCase(this.repository);

  Future<Either<String, bool>> call(AddUserEntity user) async {
    return await repository.addUser(user);
  }
}
