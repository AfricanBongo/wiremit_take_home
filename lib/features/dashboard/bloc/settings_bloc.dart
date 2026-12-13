import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../model/settings_model.dart';
import '../repository/settings_repository.dart';

part 'settings_event.dart';

part 'settings_state.dart';

@LazySingleton()
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final SettingsRepository _repository;

  SettingsBloc(this._repository) : super(SettingsInitial()) {
    on<SettingsRequested>(_onRequested);
    on<SettingsUpdated>(_onUpdated);
  }

  Future<void> _onRequested(
    SettingsRequested event,
    Emitter<SettingsState> emit,
  ) async {
    await emit.onEach(
      _repository.settings,
      onData: (setting) {
        if (setting == null) {
          emit(SettingsLoadInProgress());
        } else {
          emit(SettingsLoadSuccess(setting));
        }
      },
      onError: (error, stackTrace) {
        if (kDebugMode) {
          print(error);
        }
        emit(
          SettingsLoadFailure(
            'Oops! Something went wrong whilst we were fetching your data. Please try again',
          ),
        );
      },
    );
  }

  Future<void> _onUpdated(SettingsUpdated event, Emitter<SettingsState> emit) async {
    _repository.updateSettings(event.settings);
  }
}
