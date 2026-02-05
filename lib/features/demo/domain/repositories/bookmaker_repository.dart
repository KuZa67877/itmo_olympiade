import 'package:dartz/dartz.dart';
import '../entities/bookmaker.dart';

abstract class BookmakerRepository {
  Future<Either<Exception, List<Bookmaker>>> getOddsBookmakers();
}
