import 'package:dartz/dartz.dart';
import '../models/bookmaker_dto.dart';
import '../datasources/bookmaker_remote_data_source.dart';
import '../../domain/entities/bookmaker.dart';
import '../../domain/repositories/bookmaker_repository.dart';

class BookmakerRepositoryImpl implements BookmakerRepository {
  BookmakerRepositoryImpl({required this.remoteDataSource});

  final BookmakerRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<Bookmaker>>> getOddsBookmakers() async {
    try {
      final List<BookmakerDto> dtos = await remoteDataSource.getOddsBookmakers();
      final List<Bookmaker> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
