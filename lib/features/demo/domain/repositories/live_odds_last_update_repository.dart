import 'package:dartz/dartz.dart';
import '../entities/live_odds_last_update.dart';

abstract class LiveOddsLastUpdateRepository {
  Future<Either<Exception, List<LiveOddsLastUpdate>>> getOddsLiveChangesUpdatesOnly({required String gameId});
}
