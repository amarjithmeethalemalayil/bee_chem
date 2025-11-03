import 'package:bee_chem/features/adduser/domain/entity/location_entity.dart';
import 'package:bee_chem/features/adduser/domain/repository/add_user_repository.dart';
import 'package:fpdart/fpdart.dart';

class FetchLocationUsecase {
  final AddUserRepository repository;

  FetchLocationUsecase(this.repository);

  Future<Either<String, LocationEntity>> call() async {
    return await repository.getCurrentLocation();
  }
}
