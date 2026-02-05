import 'package:dartz/dartz.dart';
import '../entities/game.dart';

abstract class GameRepository {
  Future<Either<Exception, List<Game>>> getGamesList({String? id, String? flashId, int? leagueId, String? seasonUid, int? year, DateTime? date, DateTime? from, DateTime? to, int? status, String? homeTeam, String? awayTeam, String? team, String? bothTeams, bool? ended, bool? live, bool? upcoming, bool? today, int? offset, int? limit, int? order, int? timeZone});
}
