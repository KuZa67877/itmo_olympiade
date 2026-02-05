import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../demo/domain/entities/game.dart';
import '../../../demo/domain/entities/league_with_seasons.dart';
import '../../../demo/domain/entities/season.dart';
import '../../../demo/domain/entities/team.dart';
import '../../../demo/domain/usecases/get_games_list.dart';
import '../../../demo/domain/usecases/get_leagues.dart';
import '../../../demo/domain/usecases/get_teams_list.dart';
import 'matches_event.dart';
import 'matches_state.dart';

class MatchesBloc extends Bloc<MatchesEvent, MatchesState> {
  MatchesBloc({
    required this.getGamesList,
    required this.getLeagues,
    required this.getTeamsList,
    required this.prefs,
  }) : super(MatchesState.initial()) {
    on<LoadMatches>(_onLoad);
    on<SearchMatchesEvent>(_onSearch);
    on<ApplyMatchesFilters>(_onApplyFilters);
  }

  final GetGamesList getGamesList;
  final GetLeagues getLeagues;
  final GetTeamsList getTeamsList;
  final SharedPreferences prefs;
  static const String _cacheKey = 'matches_matches_cache';

  Future<void> _onLoad(LoadMatches event, Emitter<MatchesState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));
    await _loadFilters(emit);
    await _loadMatches(emit);
  }

  void _onSearch(SearchMatchesEvent event, Emitter<MatchesState> emit) {
    final String q = event.query.toLowerCase();
    final List<Game> filtered = state.items.where((game) {
      final String home = game.homeTeam?.name ?? '';
      final String away = game.awayTeam?.name ?? '';
      return home.toLowerCase().contains(q) || away.toLowerCase().contains(q);
    }).toList();
    emit(state.copyWith(filtered: filtered));
  }

  Future<void> _onApplyFilters(ApplyMatchesFilters event, Emitter<MatchesState> emit) async {
    emit(state.copyWith(
      leagueId: event.leagueId,
      teamId: event.teamId,
      rangeDays: event.rangeDays,
      archive: event.archive,
      isLoading: true,
      error: null,
    ));
    await _loadMatches(emit);
  }

  Future<void> _loadFilters(Emitter<MatchesState> emit) async {
    final leaguesResult = await getLeagues.execute();
    final teamsResult = await getTeamsList.execute(limit: 200);
    final List<LeagueWithSeasons> leagues = leaguesResult.getOrElse(() => <LeagueWithSeasons>[]);
    final List<Team> teams = teamsResult.getOrElse(() => <Team>[]);
    emit(state.copyWith(leagues: leagues, teams: teams));
  }

  Future<void> _loadMatches(Emitter<MatchesState> emit) async {
    final DateTime now = DateTime.now();
    final DateTime from = DateTime(now.year, now.month, now.day);
    final DateTime to = from.add(Duration(days: state.rangeDays));
    final result = await getGamesList.execute(
      leagueId: state.leagueId,
      team: state.teamId?.toString(),
      from: from,
      to: to,
      ended: state.archive ? true : null,
      upcoming: state.archive ? null : true,
      limit: 100,
      offset: 0,
    );

    result.fold(
      (failure) {
        final List<Game> cached = _loadCache();
        if (cached.isNotEmpty) {
          emit(state.copyWith(
            isLoading: false,
            items: cached,
            filtered: cached,
            fromCache: true,
            error: 'Показаны данные из кэша',
          ));
        } else {
          emit(state.copyWith(isLoading: false, error: failure.toString()));
        }
      },
      (data) {
        _saveCache(data);
        emit(state.copyWith(
          isLoading: false,
          items: data,
          filtered: data,
          fromCache: false,
        ));
      },
    );
  }

  void _saveCache(List<Game> items) {
    final List<Map<String, dynamic>> list = items.map((game) {
      return <String, dynamic>{
        'id': game.id,
        'date': game.date,
        'statusName': game.statusName,
        'homeResult': game.homeResult,
        'awayResult': game.awayResult,
        'homeName': game.homeTeam?.name,
        'awayName': game.awayTeam?.name,
        'leagueName': _leagueName(game),
        'countryName': _countryName(game),
      };
    }).toList();
    prefs.setString(_cacheKey, jsonEncode(list));
  }

  List<Game> _loadCache() {
    final String? raw = prefs.getString(_cacheKey);
    if (raw == null) return <Game>[];
    final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
    return list.whereType<Map<String, dynamic>>().map((m) {
      return Game(
        id: (m['id'] as num?)?.toInt(),
        date: m['date']?.toString(),
        statusName: m['statusName']?.toString(),
        homeResult: (m['homeResult'] as num?)?.toInt(),
        awayResult: (m['awayResult'] as num?)?.toInt(),
        homeTeam: Team(name: m['homeName']?.toString()),
        awayTeam: Team(name: m['awayName']?.toString()),
        season: Season(league: <String, dynamic>{
          'name': m['leagueName'],
          'country': m['countryName'],
        }),
      );
    }).toList();
  }

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) return '-';
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return value;
    final two = (int v) => v.toString().padLeft(2, '0');
    return '${parsed.year}-${two(parsed.month)}-${two(parsed.day)} ${two(parsed.hour)}:${two(parsed.minute)}';
  }

  String _leagueName(Game game) {
    final dynamic league = game.season?.league;
    if (league is Map) return league['name']?.toString() ?? '';
    return league?.toString() ?? '';
  }

  String _countryName(Game game) {
    final dynamic league = game.season?.league;
    if (league is Map) return league['country']?.toString() ?? '';
    return '';
  }
}
