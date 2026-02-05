import 'package:dartz/dartz.dart';
import '../models/live_odds_last_update_dto.dart';
import '../datasources/live_odds_last_update_remote_data_source.dart';
import '../../domain/entities/live_odds_last_update.dart';
import '../../domain/repositories/live_odds_last_update_repository.dart';

class LiveOddsLastUpdateRepositoryImpl implements LiveOddsLastUpdateRepository {
  LiveOddsLastUpdateRepositoryImpl({required this.remoteDataSource});

  final LiveOddsLastUpdateRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<LiveOddsLastUpdate>>> getOddsLiveChangesUpdatesOnly({required String gameId}) async {
    try {
      final List<LiveOddsLastUpdateDto> dtos = await remoteDataSource.getOddsLiveChangesUpdatesOnly(gameId: gameId);
      final List<LiveOddsLastUpdate> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
