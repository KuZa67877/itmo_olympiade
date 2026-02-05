import 'package:dartz/dartz.dart';
import '../models/game_dto.dart';
import '../datasources/game_remote_data_source.dart';
import '../../domain/entities/game.dart';
import '../../domain/repositories/game_repository.dart';

class GameRepositoryImpl implements GameRepository {
  GameRepositoryImpl({required this.remoteDataSource});

  final GameRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<Game>>> getGamesList({String? id, String? flashId, int? leagueId, String? seasonUid, int? year, DateTime? date, DateTime? from, DateTime? to, int? status, String? homeTeam, String? awayTeam, String? team, String? bothTeams, bool? ended, bool? live, bool? upcoming, bool? today, int? offset, int? limit, int? order, int? timeZone}) async {
    try {
      final List<GameDto> dtos = await remoteDataSource.getGamesList(id: id, flashId: flashId, leagueId: leagueId, seasonUid: seasonUid, year: year, date: date, from: from, to: to, status: status, homeTeam: homeTeam, awayTeam: awayTeam, team: team, bothTeams: bothTeams, ended: ended, live: live, upcoming: upcoming, today: today, offset: offset, limit: limit, order: order, timeZone: timeZone);
      final List<Game> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
