import 'package:dartz/dartz.dart';
import '../entities/bookmaker.dart';
import '../repositories/bookmaker_repository.dart';

class GetOddsBookmakers {
  GetOddsBookmakers({required this.repository});

  final BookmakerRepository repository;

  Future<Either<Exception, List<Bookmaker>>> execute() {
    return repository.getOddsBookmakers();
  }
}
