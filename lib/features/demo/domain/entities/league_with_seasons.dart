import 'package:equatable/equatable.dart';
import 'season_full.dart';

class LeagueWithSeasons extends Equatable {
  final int? id;
  final String? name;
  final dynamic country;
  final String? flashScoreId;
  final List<SeasonFull>? seasons;

  const LeagueWithSeasons({
    this.id,
    this.name,
    this.country,
    this.flashScoreId,
    this.seasons,
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    name,
    country,
    flashScoreId,
    seasons,
  ];
}
