import 'package:dartz/dartz.dart';
import '../entities/player_with_team.dart';
import '../repositories/player_with_team_repository.dart';

class GetPlayersFind {
  GetPlayersFind({required this.repository});

  final PlayerWithTeamRepository repository;

  Future<Either<Exception, List<PlayerWithTeam>>> execute({required String name}) {
    return repository.getPlayersFind(name: name);
  }
}
