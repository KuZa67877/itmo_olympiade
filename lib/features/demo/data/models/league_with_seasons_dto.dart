import '../../domain/entities/league_with_seasons.dart';
import 'season_full_dto.dart';

class LeagueWithSeasonsDto {
  final int? id;
  final String? name;
  final dynamic country;
  final String? flashScoreId;
  final List<SeasonFullDto>? seasons;

  const LeagueWithSeasonsDto({
    this.id,
    this.name,
    this.country,
    this.flashScoreId,
    this.seasons,
  });

  factory LeagueWithSeasonsDto.fromJson(Map<String, dynamic> json) {
    return LeagueWithSeasonsDto(
      id: json['id'],
      name: json['name'],
      country: json['country'],
      flashScoreId: json['flashScoreId'],
      seasons: (json['seasons'] as List<dynamic>?)?.whereType<Map<String, dynamic>>().map(SeasonFullDto.fromJson).toList(),
    );
  }
  LeagueWithSeasons toEntity() {
    return LeagueWithSeasons(
      id: id,
      name: name,
      country: country,
      flashScoreId: flashScoreId,
      seasons: seasons?.map((value) => value.toEntity()).toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'country': country,
      'flashScoreId': flashScoreId,
      'seasons': seasons?.map((value) => value.toJson()).toList(),
    };
  }
}
