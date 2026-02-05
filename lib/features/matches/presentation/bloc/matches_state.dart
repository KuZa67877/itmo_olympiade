import '../../../demo/domain/entities/game.dart';
import '../../../demo/domain/entities/league_with_seasons.dart';
import '../../../demo/domain/entities/team.dart';

class MatchesState {
  MatchesState({
    required this.items,
    required this.filtered,
    required this.leagues,
    required this.teams,
    required this.leagueId,
    required this.teamId,
    required this.rangeDays,
    required this.archive,
    required this.isLoading,
    required this.error,
    required this.fromCache,
  });

  final List<Game> items;
  final List<Game> filtered;
  final List<LeagueWithSeasons> leagues;
  final List<Team> teams;
  final int? leagueId;
  final int? teamId;
  final int rangeDays;
  final bool archive;
  final bool isLoading;
  final String? error;
  final bool fromCache;

  MatchesState copyWith({
    List<Game>? items,
    List<Game>? filtered,
    List<LeagueWithSeasons>? leagues,
    List<Team>? teams,
    int? leagueId,
    int? teamId,
    int? rangeDays,
    bool? archive,
    bool? isLoading,
    String? error,
    bool? fromCache,
  }) {
    return MatchesState(
      items: items ?? this.items,
      filtered: filtered ?? this.filtered,
      leagues: leagues ?? this.leagues,
      teams: teams ?? this.teams,
      leagueId: leagueId ?? this.leagueId,
      teamId: teamId ?? this.teamId,
      rangeDays: rangeDays ?? this.rangeDays,
      archive: archive ?? this.archive,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      fromCache: fromCache ?? this.fromCache,
    );
  }

  static MatchesState initial() => MatchesState(
        items: const <Game>[],
        filtered: const <Game>[],
        leagues: const <LeagueWithSeasons>[],
        teams: const <Team>[],
        leagueId: null,
        teamId: null,
        rangeDays: 2,
        archive: false,
        isLoading: false,
        error: null,
        fromCache: false,
      );
}
