import 'package:equatable/equatable.dart';

import '../../../demo/domain/entities/league_with_seasons.dart';
import '../../../demo/domain/entities/team.dart';

class TeamsState extends Equatable {
  const TeamsState({
    required this.items,
    required this.filtered,
    required this.leagues,
    required this.leagueId,
    required this.isLoading,
    required this.team
  });

  final List<Team> items;
  final List<Team> filtered;
  final List<LeagueWithSeasons> leagues;
  final int? leagueId;
  final bool isLoading;
  final List<String>? team;

  TeamsState copyWith({
    List<Team>? items,
    List<Team>? filtered,
    List<LeagueWithSeasons>? leagues,
    int? leagueId,
    bool? isLoading,
    List<String>? team
  }) {
    return TeamsState(
      items: items ?? this.items,
      filtered: filtered ?? this.filtered,
      leagues: leagues ?? this.leagues,
      leagueId: leagueId ?? this.leagueId,
      isLoading: isLoading ?? this.isLoading,
      team: team ?? this.team
    );
  }

  @override
  List<Object?> get props => <Object?>[items, filtered, leagues, leagueId, isLoading];

  static TeamsState initial() => const TeamsState(
        items: <Team>[],
        filtered: <Team>[],
        leagues: <LeagueWithSeasons>[],
        leagueId: null,
        isLoading: false,
        team: <String>[]
      );
}
