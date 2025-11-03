import 'package:bee_chem/features/adduser/domain/entity/add_user_entity.dart';
import 'package:bee_chem/features/adduser/domain/entity/location_entity.dart';
import 'package:bee_chem/features/adduser/domain/entity/roles_entity.dart';
import 'package:bee_chem/features/adduser/domain/usecase/add_user_usecase.dart';
import 'package:bee_chem/features/adduser/domain/usecase/fetch_location_usecase.dart';
import 'package:bee_chem/features/adduser/domain/usecase/fetch_roles_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'add_user_event.dart';
part 'add_user_state.dart';

class AddUserBloc extends Bloc<AddUserEvent, AddUserState> {
  final FetchRolesUsecase fetchRolesUseCase;
  final FetchLocationUsecase fetchLocationUsecase;
  final AddUserUseCase addUserUseCase;

  AddUserBloc({
    required this.fetchRolesUseCase,
    required this.fetchLocationUsecase,
    required this.addUserUseCase,
  }) : super(AddUserInitial()) {
    on<FetchUserRoles>(_onFetchUserRoles);
    on<FetchLocationEvent>(_onFetchLocation);
    on<SaveTapped>(_addUser);
  }

  Future<void> _onFetchUserRoles(
    FetchUserRoles event,
    Emitter<AddUserState> emit,
  ) async {
    emit(UserRoleLoading());
    final result = await fetchRolesUseCase();
    result.match(
      (error) => emit(UserRoleFetchingError(message: error)),
      (roles) => emit(UserRoleLoaded(roles)),
    );
  }

  Future<void> _onFetchLocation(
    FetchLocationEvent event,
    Emitter<AddUserState> emit,
  ) async {
    emit(LocationFetching());
    final result = await fetchLocationUsecase();

    result.match(
      (error) => emit(LocationFetchError(message: error)),
      (location) => emit(LocationLoaded(location)),
    );
  }

  Future<void> _addUser(SaveTapped event, Emitter<AddUserState> emit) async {
    emit(AddUserLoading());
    final result = await addUserUseCase(event.user);
    result.match(
      (error) => emit(AddUserError(error)),
      (_) => emit(AddUserSuccess()),
    );
  }
}
