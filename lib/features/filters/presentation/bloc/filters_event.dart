import 'package:equatable/equatable.dart';

abstract class FiltersEvent extends Equatable {
  const FiltersEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class FiltersInit extends FiltersEvent {
  const FiltersInit({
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

class FiltersLeagueChanged extends FiltersEvent {
  const FiltersLeagueChanged(this.value);
  final int? value;
  @override
  List<Object?> get props => <Object?>[value];
}

class FiltersTeamChanged extends FiltersEvent {
  const FiltersTeamChanged(this.value);
  final int? value;
  @override
  List<Object?> get props => <Object?>[value];
}

class FiltersRangeChanged extends FiltersEvent {
  const FiltersRangeChanged(this.value);
  final int value;
  @override
  List<Object?> get props => <Object?>[value];
}

class FiltersArchiveChanged extends FiltersEvent {
  const FiltersArchiveChanged(this.value);
  final bool value;
  @override
  List<Object?> get props => <Object?>[value];
}

class FiltersApplyPressed extends FiltersEvent {}
