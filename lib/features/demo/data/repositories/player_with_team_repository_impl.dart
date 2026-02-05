import 'package:dartz/dartz.dart';
import '../models/player_with_team_dto.dart';
import '../datasources/player_with_team_remote_data_source.dart';
import '../../domain/entities/player_with_team.dart';
import '../../domain/repositories/player_with_team_repository.dart';

class PlayerWithTeamRepositoryImpl implements PlayerWithTeamRepository {
  PlayerWithTeamRepositoryImpl({required this.remoteDataSource});

  final PlayerWithTeamRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<PlayerWithTeam>>> getPlayersFind({required String name}) async {
    try {
      final List<PlayerWithTeamDto> dtos = await remoteDataSource.getPlayersFind(name: name);
      final List<PlayerWithTeam> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
