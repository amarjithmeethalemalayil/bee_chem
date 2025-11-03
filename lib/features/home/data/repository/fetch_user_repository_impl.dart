import 'package:bee_chem/features/home/domain/repository/fetch_user_repository.dart';
import 'package:fpdart/fpdart.dart';
import '../../domain/entity/user_data_entity.dart';
import '../datasource/user_remote_data_source.dart';

class FetchUserRepositoryImpl implements FetchUserRepository {
  final UserRemoteDataSource remoteDataSource;

  FetchUserRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<String, List<UserDataEntity>>> getUsers() async {
    final result = await remoteDataSource.fetchUsers();

    return result.map((models) => models.map((m) => m.toEntity()).toList());
  }
}
