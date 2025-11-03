import 'package:bee_chem/features/adduser/data/datasource/add_user_local_data_source.dart';
import 'package:bee_chem/features/adduser/data/datasource/add_user_remote_data_source.dart';
import 'package:bee_chem/features/adduser/data/model/add_user_model.dart';
import 'package:bee_chem/features/adduser/domain/entity/add_user_entity.dart';
import 'package:bee_chem/features/adduser/domain/entity/location_entity.dart';
import 'package:bee_chem/features/adduser/domain/entity/roles_entity.dart';
import 'package:bee_chem/features/adduser/domain/repository/add_user_repository.dart';
import 'package:fpdart/fpdart.dart';

class AddUserRepositoryImpl implements AddUserRepository {
  final AddUserRemoteDataSource remoteDataSource;
  final AddUserLocalDataSource localDataSource;

  AddUserRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<String, List<RolesEntity>>> fetchRoles() async {
    final result = await remoteDataSource.fetchRoles();
    return result.map((roles) {
      return roles.map<RolesEntity>((role) {
        return RolesEntity(id: role.id, role: role.role);
      }).toList();
    });
  }

  @override
  Future<Either<String, LocationEntity>> getCurrentLocation() async {
    final result = await localDataSource.getLocation();
    return result.map(
      (model) =>
          LocationEntity(latitude: model.latitude, longitude: model.longitude),
    );
  }

  @override
  Future<Either<String, bool>> addUser(AddUserEntity user) async {
    try {
      final userModel = AddUserModel.fromEntity(user);
      final result = await remoteDataSource.addUser(user: userModel);
      return result;
    } catch (e) {
      return Left('Error adding user: $e');
    }
  }
}
