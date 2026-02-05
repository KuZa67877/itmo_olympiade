import 'package:dartz/dartz.dart';
import '../entities/market_change_history.dart';

abstract class MarketChangeHistoryRepository {
  Future<Either<Exception, List<MarketChangeHistory>>> getOddsLiveChangesGameid({String? markets, String? outcomes});
}
