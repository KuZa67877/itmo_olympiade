import '../../domain/entities/season.dart';

class SeasonDto {
  final String? uid;
  final int? year;
  final dynamic league;

  const SeasonDto({
    this.uid,
    this.year,
    this.league,
  });

  factory SeasonDto.fromJson(Map<String, dynamic> json) {
    return SeasonDto(
      uid: json['uid'],
      year: json['year'],
      league: json['league'],
    );
  }
  Season toEntity() {
    return Season(
      uid: uid,
      year: year,
      league: league,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'uid': uid,
      'year': year,
      'league': league,
    };
  }
}
