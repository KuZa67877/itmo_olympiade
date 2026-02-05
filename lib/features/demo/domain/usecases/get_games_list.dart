import 'package:dartz/dartz.dart';
import '../entities/game.dart';
import '../repositories/game_repository.dart';

class GetGamesList {
  GetGamesList({required this.repository});

  final GameRepository repository;

  Future<Either<Exception, List<Game>>> execute({String? id, String? flashId, int? leagueId, String? seasonUid, int? year, DateTime? date, DateTime? from, DateTime? to, int? status, String? homeTeam, String? awayTeam, String? team, String? bothTeams, bool? ended, bool? live, bool? upcoming, bool? today, int? offset, int? limit, int? order, int? timeZone}) {
    return repository.getGamesList(id: id, flashId: flashId, leagueId: leagueId, seasonUid: seasonUid, year: year, date: date, from: from, to: to, status: status, homeTeam: homeTeam, awayTeam: awayTeam, team: team, bothTeams: bothTeams, ended: ended, live: live, upcoming: upcoming, today: today, offset: offset, limit: limit, order: order, timeZone: timeZone);
  }
}
