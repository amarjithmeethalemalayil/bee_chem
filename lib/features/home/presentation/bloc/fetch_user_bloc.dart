import 'package:bee_chem/features/home/domain/usecase/fetch_users_usecase.dart';
import 'package:bee_chem/features/home/domain/entity/user_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'fetch_user_event.dart';
part 'fetch_user_state.dart';

class FetchUserBloc extends Bloc<FetchUserEvent, FetchUserState> {
  final FetchUsersUsecase fetchUserUseCase;
  List<UserDataEntity> _allUsers = [];

  FetchUserBloc(this.fetchUserUseCase) : super(FetchUserInitial()) {
    on<FetchUsersEvent>(_onFetchUsers);
    on<SearchUsersEvent>(_onSearchUsers);
  }
  Future<void> _onFetchUsers(
    FetchUsersEvent event,
    Emitter<FetchUserState> emit,
  ) async {
    emit(FetchUserLoading());
    final result = await fetchUserUseCase();
    result.match((failure) => emit(FetchUserError(failure)), (users) {
      _allUsers = users;
      emit(FetchUserLoaded(users));
    });
  }

  void _onSearchUsers(SearchUsersEvent event, Emitter<FetchUserState> emit) {
    final query = event.query.toLowerCase();
    if (query.isEmpty) {
      emit(FetchUserLoaded(_allUsers));
      return;
    }
    final filtered = _allUsers.where((user) {
      final name = user.firstName.toLowerCase();
      final role = user.roleDetails.isNotEmpty
          ? user.roleDetails.first.role.toLowerCase()
          : '';
      final address = user.address.toLowerCase();
      return name.contains(query) ||
          role.contains(query) ||
          address.contains(query);
    }).toList();
    emit(FetchUserLoaded(filtered));
  }
}
