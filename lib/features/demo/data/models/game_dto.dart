import '../../domain/entities/game.dart';
import 'team_dto.dart';
import 'season_dto.dart';
import 'bet_dto.dart';

class GameDto {
  final int? id;
  final String? flashId;
  final String? date;
  final int? dateUtc;
  final int? status;
  final List<String>? periods;
  final String? statusName;
  final int? elapsed;
  final int? extraMinutes;
  final int? homeResult;
  final int? awayResult;
  final int? homeHTResult;
  final int? awayHTResult;
  final int? homeFTResult;
  final int? awayFTResult;
  final TeamDto? homeTeam;
  final TeamDto? awayTeam;
  final SeasonDto? season;
  final String? roundName;
  final List<BetDto>? odds;

  const GameDto({
    this.id,
    this.flashId,
    this.date,
    this.dateUtc,
    this.status,
    this.periods,
    this.statusName,
    this.elapsed,
    this.extraMinutes,
    this.homeResult,
    this.awayResult,
    this.homeHTResult,
    this.awayHTResult,
    this.homeFTResult,
    this.awayFTResult,
    this.homeTeam,
    this.awayTeam,
    this.season,
    this.roundName,
    this.odds,
  });

  factory GameDto.fromJson(Map<String, dynamic> json) {
    return GameDto(
      id: json['id'],
      flashId: json['flashId'],
      date: json['date'],
      dateUtc: json['dateUtc'],
      status: json['status'],
      periods: (json['periods'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      statusName: json['statusName'],
      elapsed: json['elapsed'],
      extraMinutes: json['extraMinutes'],
      homeResult: json['homeResult'],
      awayResult: json['awayResult'],
      homeHTResult: json['homeHTResult'],
      awayHTResult: json['awayHTResult'],
      homeFTResult: json['homeFTResult'],
      awayFTResult: json['awayFTResult'],
      homeTeam: json['homeTeam'] == null ? null : TeamDto.fromJson(json['homeTeam'] as Map<String, dynamic>),
      awayTeam: json['awayTeam'] == null ? null : TeamDto.fromJson(json['awayTeam'] as Map<String, dynamic>),
      season: json['season'] == null ? null : SeasonDto.fromJson(json['season'] as Map<String, dynamic>),
      roundName: json['roundName'],
      odds: (json['odds'] as List<dynamic>?)?.whereType<Map<String, dynamic>>().map(BetDto.fromJson).toList(),
    );
  }
  Game toEntity() {
    return Game(
      id: id,
      flashId: flashId,
      date: date,
      dateUtc: dateUtc,
      status: status,
      periods: periods,
      statusName: statusName,
      elapsed: elapsed,
      extraMinutes: extraMinutes,
      homeResult: homeResult,
      awayResult: awayResult,
      homeHTResult: homeHTResult,
      awayHTResult: awayHTResult,
      homeFTResult: homeFTResult,
      awayFTResult: awayFTResult,
      homeTeam: homeTeam?.toEntity(),
      awayTeam: awayTeam?.toEntity(),
      season: season?.toEntity(),
      roundName: roundName,
      odds: odds?.map((value) => value.toEntity()).toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'flashId': flashId,
      'date': date,
      'dateUtc': dateUtc,
      'status': status,
      'periods': periods,
      'statusName': statusName,
      'elapsed': elapsed,
      'extraMinutes': extraMinutes,
      'homeResult': homeResult,
      'awayResult': awayResult,
      'homeHTResult': homeHTResult,
      'awayHTResult': awayHTResult,
      'homeFTResult': homeFTResult,
      'awayFTResult': awayFTResult,
      'homeTeam': homeTeam?.toJson(),
      'awayTeam': awayTeam?.toJson(),
      'season': season?.toJson(),
      'roundName': roundName,
      'odds': odds?.map((value) => value.toJson()).toList(),
    };
  }
}
