import 'package:dartz/dartz.dart';
import '../entities/bookmaker_odds.dart';
import '../repositories/bookmaker_odds_repository.dart';

class GetOddsGameid {
  GetOddsGameid({required this.repository});

  final BookmakerOddsRepository repository;

  Future<Either<Exception, List<BookmakerOdds>>> execute({String? bookmakerId, bool? opening}) {
    return repository.getOddsGameid(bookmakerId: bookmakerId, opening: opening);
  }
}
