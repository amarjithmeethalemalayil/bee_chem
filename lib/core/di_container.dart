import 'package:bee_chem/core/utils/save_token.dart';
import 'package:bee_chem/features/adduser/domain/usecase/add_user_usecase.dart';
import 'package:bee_chem/features/adduser/domain/usecase/fetch_location_usecase.dart';
import 'package:bee_chem/features/auth/data/datasource/login_data_source.dart';
import 'package:bee_chem/features/auth/data/repository/login_repository_impl.dart';
import 'package:bee_chem/features/auth/domain/repository/login_repository.dart';
import 'package:bee_chem/features/auth/domain/usecase/login_usecase.dart';
import 'package:bee_chem/features/auth/presentation/bloc/login_bloc.dart';
import 'package:bee_chem/features/home/data/datasource/user_remote_data_source.dart';
import 'package:bee_chem/features/home/data/repository/fetch_user_repository_impl.dart';
import 'package:bee_chem/features/home/domain/repository/fetch_user_repository.dart';
import 'package:bee_chem/features/home/domain/usecase/fetch_users_usecase.dart';
import 'package:bee_chem/features/home/presentation/bloc/fetch_user_bloc.dart';
import 'package:bee_chem/features/adduser/data/datasource/add_user_remote_data_source.dart';
import 'package:bee_chem/features/adduser/data/datasource/add_user_local_data_source.dart';
import 'package:bee_chem/features/adduser/data/repository/add_user_repository_impl.dart';
import 'package:bee_chem/features/adduser/domain/repository/add_user_repository.dart';
import 'package:bee_chem/features/adduser/domain/usecase/fetch_roles_usecase.dart';
import 'package:bee_chem/features/adduser/presentation/bloc/add_user_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // 🔹 Core
  sl.registerLazySingleton<http.Client>(() => http.Client());
  sl.registerLazySingleton<SecureStorageHelper>(() => SecureStorageHelper());

  // 🔹 AUTH - Login
  sl.registerLazySingleton<LoginDataSource>(
    () => LoginDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(dataSource: sl()),
  );

  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(repository: sl()));

  sl.registerFactory<LoginBloc>(
    () => LoginBloc(loginUseCase: sl(), secureStorageHelper: sl()),
  );

  // 🔹 HOME - Fetch Users
  sl.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(client: sl(), secureStorageHelper: sl()),
  );

  sl.registerLazySingleton<FetchUserRepository>(
    () => FetchUserRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<FetchUsersUsecase>(() => FetchUsersUsecase(sl()));

  sl.registerFactory<FetchUserBloc>(() => FetchUserBloc(sl()));

  // 🔹 ADD USER - Data Sources
  sl.registerLazySingleton<AddUserRemoteDataSource>(
    () => AddUserRemoteDataSourceImpl(client: sl(), secureStorageHelper: sl()),
  );

  sl.registerLazySingleton<AddUserLocalDataSource>(
    () => AddUserLocalDataSourceImpl(),
  );

  // 🔹 ADD USER - Repository
  sl.registerLazySingleton<AddUserRepository>(
    () => AddUserRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(), // ✅ now injected properly
    ),
  );

  // 🔹 ADD USER - Use Cases
  sl.registerLazySingleton<FetchRolesUsecase>(() => FetchRolesUsecase(sl()));
  sl.registerLazySingleton<FetchLocationUsecase>(
    () => FetchLocationUsecase(sl()),
  );

  sl.registerLazySingleton<AddUserUseCase>(() => AddUserUseCase(sl()));

  // 🔹 ADD USER - Bloc
  sl.registerFactory<AddUserBloc>(
    () => AddUserBloc(
      fetchRolesUseCase: sl(),
      fetchLocationUsecase: sl(),
      addUserUseCase: sl(),
    ),
  );
}
