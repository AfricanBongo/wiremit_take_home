part of 'user_bloc.dart';

sealed class UserState extends Equatable {
  const UserState();
  @override
  List<Object> get props => [identityHashCode(this)];
}

final class UserInitial extends UserState {
}

final class UserLoadInProgress extends UserState {
  const UserLoadInProgress();
}

final class UserLoadSuccess extends UserState {
  final UserModel user;
  const UserLoadSuccess(this.user);

  @override
  List<Object> get props => [user];
}

final class UserLoadFailure extends UserState {
  final String message;
  const UserLoadFailure(this.message);

  @override
  List<Object> get props => [message];
}
