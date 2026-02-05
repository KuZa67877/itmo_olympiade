import 'package:equatable/equatable.dart';

abstract class TeamsEvent extends Equatable {
  const TeamsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class LoadTeams extends TeamsEvent {}

class LoadCommand extends TeamsEvent{
  const LoadCommand(this.id);
  final int id;
}

class SearchTeams extends TeamsEvent {
  const SearchTeams(this.query);
  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}

class SelectTeamLeague extends TeamsEvent {
  const SelectTeamLeague(this.leagueId);
  final int? leagueId;

  @override
  List<Object?> get props => <Object?>[leagueId];
}
