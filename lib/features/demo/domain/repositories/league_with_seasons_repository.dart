import 'package:dartz/dartz.dart';
import '../entities/league_with_seasons.dart';

abstract class LeagueWithSeasonsRepository {
  Future<Either<Exception, List<LeagueWithSeasons>>> getLeagues();
}
