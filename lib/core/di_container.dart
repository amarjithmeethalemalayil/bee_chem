import 'package:bee_chem/features/auth/data/datasource/login_data_source.dart';
import 'package:bee_chem/features/auth/data/repository/login_repository_impl.dart';
import 'package:bee_chem/features/auth/domain/repository/login_repository.dart';
import 'package:bee_chem/features/auth/domain/usecase/login_usecase.dart';
import 'package:bee_chem/features/auth/presentation/bloc/login_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // 🔹 External
  sl.registerLazySingleton<http.Client>(() => http.Client());

  sl.registerLazySingleton<LoginDataSource>(
    () => LoginDataSourceImpl(client: sl()),
  );

  sl.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(dataSource: sl()),
  );

  // 🔹 Use case
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(repository: sl()));

  // 🔹 Bloc
  sl.registerFactory<LoginBloc>(() => LoginBloc(loginUseCase: sl()));
}
