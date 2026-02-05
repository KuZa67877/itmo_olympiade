import 'package:dartz/dartz.dart';
import '../entities/live_odds_last_update.dart';
import '../repositories/live_odds_last_update_repository.dart';

class GetOddsLiveChangesUpdatesOnly {
  GetOddsLiveChangesUpdatesOnly({required this.repository});

  final LiveOddsLastUpdateRepository repository;

  Future<Either<Exception, List<LiveOddsLastUpdate>>> execute({required String gameId}) {
    return repository.getOddsLiveChangesUpdatesOnly(gameId: gameId);
  }
}
