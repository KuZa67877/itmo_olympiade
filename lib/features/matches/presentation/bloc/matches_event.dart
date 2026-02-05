import 'package:equatable/equatable.dart';

abstract class MatchesEvent extends Equatable {
  const MatchesEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class LoadMatches extends MatchesEvent {}

class SearchMatchesEvent extends MatchesEvent {
  const SearchMatchesEvent(this.query);
  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}

class ApplyMatchesFilters extends MatchesEvent {
  const ApplyMatchesFilters({
    required this.leagueId,
    required this.teamId,
    required this.rangeDays,
    required this.archive,
  });

  final int? leagueId;
  final int? teamId;
  final int rangeDays;
  final bool archive;

  @override
  List<Object?> get props => <Object?>[leagueId, teamId, rangeDays, archive];
}
