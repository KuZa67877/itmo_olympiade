import 'package:equatable/equatable.dart';

class FiltersState extends Equatable {
  const FiltersState({
    required this.leagueId,
    required this.teamId,
    required this.rangeDays,
    required this.archive,
    required this.submitted,
  });

  final int? leagueId;
  final int? teamId;
  final int rangeDays;
  final bool archive;
  final bool submitted;

  FiltersState copyWith({
    int? leagueId,
    int? teamId,
    int? rangeDays,
    bool? archive,
    bool? submitted,
  }) {
    return FiltersState(
      leagueId: leagueId ?? this.leagueId,
      teamId: teamId ?? this.teamId,
      rangeDays: rangeDays ?? this.rangeDays,
      archive: archive ?? this.archive,
      submitted: submitted ?? this.submitted,
    );
  }

  @override
  List<Object?> get props => <Object?>[leagueId, teamId, rangeDays, archive, submitted];
}
