import 'package:equatable/equatable.dart';
import 'team.dart';
import 'season.dart';
import 'bet.dart';

class Game extends Equatable {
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
  final Team? homeTeam;
  final Team? awayTeam;
  final Season? season;
  final String? roundName;
  final List<Bet>? odds;

  const Game({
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

  @override
  List<Object?> get props => <Object?>[
    id,
    flashId,
    date,
    dateUtc,
    status,
    periods,
    statusName,
    elapsed,
    extraMinutes,
    homeResult,
    awayResult,
    homeHTResult,
    awayHTResult,
    homeFTResult,
    awayFTResult,
    homeTeam,
    awayTeam,
    season,
    roundName,
    odds,
  ];
}
