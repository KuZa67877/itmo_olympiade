import 'package:dartz/dartz.dart';
import '../models/event_dto.dart';
import '../datasources/event_remote_data_source.dart';
import '../../domain/entities/event.dart';
import '../../domain/repositories/event_repository.dart';

class EventRepositoryImpl implements EventRepository {
  EventRepositoryImpl({required this.remoteDataSource});

  final EventRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<Event>>> getPlayersIdEvents({bool? includeAssists, int? offset, int? limit}) async {
    try {
      final List<EventDto> dtos = await remoteDataSource.getPlayersIdEvents(includeAssists: includeAssists, offset: offset, limit: limit);
      final List<Event> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }

}
