import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:wiremit_take_home/features/dashboard/repository/user_repository.dart';

import '../model/user_model.dart';

part 'user_event.dart';

part 'user_state.dart';

@injectable
class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _repository;

  UserBloc(this._repository) : super(UserInitial()) {
    on<UserRequested>(_onUserRequested);
    on<UserFailureForced>(_onUserFailureForced);
  }

  Future<void> _onUserRequested(
    UserEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoadInProgress());
    try {
      final user = await _repository.getUser();
      emit(UserLoadSuccess(user));
    } catch (e) {
      emit(UserLoadFailure(e.toString()));
    }
  }

  Future<void> _onUserFailureForced(
    UserEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(
      UserLoadFailure(
        'We encountered an error while loading your data. Please try again later.',
      ),
    );
  }
}
