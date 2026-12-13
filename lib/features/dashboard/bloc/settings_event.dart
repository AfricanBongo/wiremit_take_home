part of 'settings_bloc.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [identityHashCode(this)];
}

final class SettingsRequested extends SettingsEvent {
  const SettingsRequested();
}

final class SettingsUpdated extends SettingsEvent {
  final SettingsModel settings;
  const SettingsUpdated(this.settings);
}
