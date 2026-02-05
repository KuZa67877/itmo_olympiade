import 'package:dartz/dartz.dart';
import '../entities/bookmaker_odds.dart';

abstract class BookmakerOddsRepository {
  Future<Either<Exception, List<BookmakerOdds>>> getOddsGameid({String? bookmakerId, bool? opening});
}
