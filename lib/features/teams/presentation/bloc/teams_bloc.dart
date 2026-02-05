import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../demo/domain/entities/league_with_seasons.dart';
import '../../../demo/domain/entities/team.dart';
import '../../../demo/domain/usecases/get_leagues.dart';
import '../../../demo/domain/usecases/get_teams_list.dart';
import 'teams_event.dart';
import 'teams_state.dart';

class TeamsBloc extends Bloc<TeamsEvent, TeamsState> {
  TeamsBloc({required this.getTeamsList, required this.getLeagues}) : super(TeamsState.initial()) {
    on<LoadTeams>(_onLoad);
    on<SearchTeams>(_onSearch);
    on<SelectTeamLeague>(_onSelectLeague);
    on<LoadCommand>(_onLoadCommand);
  }

  final GetTeamsList getTeamsList;
  final GetLeagues getLeagues;

  Future<void> _onLoad(LoadTeams event, Emitter<TeamsState> emit) async {
    emit(state.copyWith(isLoading: true));
    final leaguesResult = await getLeagues.execute();
    final teamsResult = await getTeamsList.execute(limit: 200);
    final leagues = leaguesResult.getOrElse(() => <LeagueWithSeasons>[]);
    final items = teamsResult.getOrElse(() => <Team>[]);
    emit(state.copyWith(isLoading: false, items: items, filtered: items, leagues: leagues));
  }

  void _onSearch(SearchTeams event, Emitter<TeamsState> emit) {
    final String q = event.query.toLowerCase();
    final List<Team> filtered = state.items
        .where((e) => (e.name ?? '').toLowerCase().contains(q))
        .where((e) => _matchLeague(e, state.leagueId))
        .toList();
    emit(state.copyWith(filtered: filtered));
  }

  void _onSelectLeague(SelectTeamLeague event, Emitter<TeamsState> emit) {
    emit(state.copyWith(leagueId: event.leagueId));
    final List<Team> filtered = state.items
        .where((e) => _matchLeague(e, event.leagueId))
        .toList();
    emit(state.copyWith(filtered: filtered));
  }
  Future<void> _onLoadCommand(LoadCommand event, Emitter<TeamsState> emit) async{
   final teamResult =  await getTeamsList.executeTeam( id: event.id);
  
   emit(state.copyWith(team: teamResult));

    
  }

  bool _matchLeague(Team team, int? leagueId) {
    if (leagueId == null) return true;
    final String? leagueCountry = _leagueCountryById(leagueId, state.leagues);
    if (leagueCountry == null || leagueCountry.isEmpty) return true;
    final dynamic c = team.country;
    if (c is Map) {
      final String name = c['name']?.toString() ?? c['title']?.toString() ?? '';
      return name == leagueCountry;
    }
    return c?.toString() == leagueCountry;
  }

  String? _leagueCountryById(int leagueId, List<LeagueWithSeasons> leagues) {
    for (final league in leagues) {
      if (league.id == leagueId) {
        final dynamic c = league.country;
        if (c is Map) {
          return c['name']?.toString() ?? c['title']?.toString();
        }
        return c?.toString();
      }
    }
    return null;
  }
}
