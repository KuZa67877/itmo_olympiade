import 'package:dartz/dartz.dart';
import '../entities/market_change_history.dart';
import '../repositories/market_change_history_repository.dart';

class GetOddsLiveChangesGameid {
  GetOddsLiveChangesGameid({required this.repository});

  final MarketChangeHistoryRepository repository;

  Future<Either<Exception, List<MarketChangeHistory>>> execute({String? markets, String? outcomes}) {
    return repository.getOddsLiveChangesGameid(markets: markets, outcomes: outcomes);
  }
}
