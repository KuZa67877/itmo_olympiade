import 'package:dartz/dartz.dart';
import '../models/league_with_seasons_dto.dart';
import '../datasources/league_with_seasons_remote_data_source.dart';
import '../../domain/entities/league_with_seasons.dart';
import '../../domain/repositories/league_with_seasons_repository.dart';

class LeagueWithSeasonsRepositoryImpl implements LeagueWithSeasonsRepository {
  LeagueWithSeasonsRepositoryImpl({required this.remoteDataSource});

  final LeagueWithSeasonsRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<LeagueWithSeasons>>> getLeagues() async {
    try {
      final List<LeagueWithSeasonsDto> dtos = await remoteDataSource.getLeagues();
      final List<LeagueWithSeasons> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
