import 'package:dartz/dartz.dart';
import '../models/market_change_history_dto.dart';
import '../datasources/market_change_history_remote_data_source.dart';
import '../../domain/entities/market_change_history.dart';
import '../../domain/repositories/market_change_history_repository.dart';

class MarketChangeHistoryRepositoryImpl implements MarketChangeHistoryRepository {
  MarketChangeHistoryRepositoryImpl({required this.remoteDataSource});

  final MarketChangeHistoryRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<MarketChangeHistory>>> getOddsLiveChangesGameid({String? markets, String? outcomes}) async {
    try {
      final List<MarketChangeHistoryDto> dtos = await remoteDataSource.getOddsLiveChangesGameid(markets: markets, outcomes: outcomes);
      final List<MarketChangeHistory> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
