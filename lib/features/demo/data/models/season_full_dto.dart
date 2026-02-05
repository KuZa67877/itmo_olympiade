import '../../domain/entities/season_full.dart';

class SeasonFullDto {
  final String? uid;
  final int? year;
  final dynamic league;
  final String? dateStart;
  final String? dateEnd;
  final String? flashScoreId;

  const SeasonFullDto({
    this.uid,
    this.year,
    this.league,
    this.dateStart,
    this.dateEnd,
    this.flashScoreId,
  });

  factory SeasonFullDto.fromJson(Map<String, dynamic> json) {
    return SeasonFullDto(
      uid: json['uid'],
      year: json['year'],
      league: json['league'],
      dateStart: json['dateStart'],
      dateEnd: json['dateEnd'],
      flashScoreId: json['flashScoreId'],
    );
  }
  SeasonFull toEntity() {
    return SeasonFull(
      uid: uid,
      year: year,
      league: league,
      dateStart: dateStart,
      dateEnd: dateEnd,
      flashScoreId: flashScoreId,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'uid': uid,
      'year': year,
      'league': league,
      'dateStart': dateStart,
      'dateEnd': dateEnd,
      'flashScoreId': flashScoreId,
    };
  }
}
