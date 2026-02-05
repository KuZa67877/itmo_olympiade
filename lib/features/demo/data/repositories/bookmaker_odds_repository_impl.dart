import 'package:dartz/dartz.dart';
import '../models/bookmaker_odds_dto.dart';
import '../datasources/bookmaker_odds_remote_data_source.dart';
import '../../domain/entities/bookmaker_odds.dart';
import '../../domain/repositories/bookmaker_odds_repository.dart';

class BookmakerOddsRepositoryImpl implements BookmakerOddsRepository {
  BookmakerOddsRepositoryImpl({required this.remoteDataSource});

  final BookmakerOddsRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<BookmakerOdds>>> getOddsGameid({String? bookmakerId, bool? opening}) async {
    try {
      final List<BookmakerOddsDto> dtos = await remoteDataSource.getOddsGameid(bookmakerId: bookmakerId, opening: opening);
      final List<BookmakerOdds> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
