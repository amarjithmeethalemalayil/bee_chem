import 'package:bee_chem/features/adduser/domain/entity/add_user_entity.dart';
import 'package:bee_chem/features/adduser/domain/entity/location_entity.dart';
import 'package:bee_chem/features/adduser/domain/entity/roles_entity.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AddUserRepository {
  Future<Either<String, List<RolesEntity>>> fetchRoles();
  Future<Either<String, LocationEntity>> getCurrentLocation();
  Future<Either<String, bool>> addUser(AddUserEntity user);
}
