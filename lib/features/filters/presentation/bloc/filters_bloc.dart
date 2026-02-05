import 'package:flutter_bloc/flutter_bloc.dart';

import 'filters_event.dart';
import 'filters_state.dart';

class FiltersBloc extends Bloc<FiltersEvent, FiltersState> {
  FiltersBloc()
      : super(const FiltersState(
          leagueId: null,
          teamId: null,
          rangeDays: 2,
          archive: false,
          submitted: false,
        )) {
    on<FiltersInit>(_onInit);
    on<FiltersLeagueChanged>(_onLeague);
    on<FiltersTeamChanged>(_onTeam);
    on<FiltersRangeChanged>(_onRange);
    on<FiltersArchiveChanged>(_onArchive);
    on<FiltersApplyPressed>(_onApply);
  }

  void _onInit(FiltersInit event, Emitter<FiltersState> emit) {
    emit(state.copyWith(
      leagueId: event.leagueId,
      teamId: event.teamId,
      rangeDays: event.rangeDays,
      archive: event.archive,
      submitted: false,
    ));
  }

  void _onLeague(FiltersLeagueChanged event, Emitter<FiltersState> emit) =>
      emit(state.copyWith(leagueId: event.value));

  void _onTeam(FiltersTeamChanged event, Emitter<FiltersState> emit) =>
      emit(state.copyWith(teamId: event.value));

  void _onRange(FiltersRangeChanged event, Emitter<FiltersState> emit) =>
      emit(state.copyWith(rangeDays: event.value));

  void _onArchive(FiltersArchiveChanged event, Emitter<FiltersState> emit) =>
      emit(state.copyWith(archive: event.value));

  void _onApply(FiltersApplyPressed event, Emitter<FiltersState> emit) =>
      emit(state.copyWith(submitted: true));
}
