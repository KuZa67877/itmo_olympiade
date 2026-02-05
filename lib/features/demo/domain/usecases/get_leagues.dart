import 'package:dartz/dartz.dart';
import '../entities/league_with_seasons.dart';
import '../repositories/league_with_seasons_repository.dart';

class GetLeagues {
  GetLeagues({required this.repository});

  final LeagueWithSeasonsRepository repository;

  Future<Either<Exception, List<LeagueWithSeasons>>> execute() {
    return repository.getLeagues();
  }
}
