import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../demo/domain/entities/player_with_team.dart';
import '../../../demo/domain/usecases/get_players_find.dart';
import 'players_event.dart';
import 'players_state.dart';

class PlayersBloc extends Bloc<PlayersEvent, PlayersState> {
  PlayersBloc({required this.getPlayersFind}) : super(PlayersState.initial()) {
    on<SearchPlayers>(_onSearch);
  }

  final GetPlayersFind getPlayersFind;

  Future<void> _onSearch(SearchPlayers event, Emitter<PlayersState> emit) async {
    final String q = event.query.trim();
    if (q.length < 2) {
      emit(state.copyWith(items: <PlayerWithTeam>[]));
      return;
    }
    emit(state.copyWith(isLoading: true));
    final result = await getPlayersFind.execute(name: q);
    final items = result.getOrElse(() => <PlayerWithTeam>[]);
    emit(state.copyWith(isLoading: false, items: items));
  }
}
