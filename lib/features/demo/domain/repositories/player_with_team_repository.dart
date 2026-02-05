import 'package:dartz/dartz.dart';
import '../entities/player_with_team.dart';

abstract class PlayerWithTeamRepository {
  Future<Either<Exception, List<PlayerWithTeam>>> getPlayersFind({required String name});
}
