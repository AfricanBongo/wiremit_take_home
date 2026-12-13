part of 'settings_bloc.dart';

sealed class SettingsState extends Equatable {
  const SettingsState();
  @override
  List<Object?> get props => [identityHashCode(this)];
}

final class SettingsInitial extends SettingsState {
  const SettingsInitial();
}

final class SettingsLoadInProgress extends SettingsState {
  const SettingsLoadInProgress();
}

final class SettingsLoadSuccess extends SettingsState {
  final SettingsModel settings;
  const SettingsLoadSuccess(this.settings);

  @override
  List<Object?> get props => [settings];
}

final class SettingsLoadFailure extends SettingsState {
  final String message;
  const SettingsLoadFailure(this.message);

  @override
  List<Object?> get props => [message];
}
