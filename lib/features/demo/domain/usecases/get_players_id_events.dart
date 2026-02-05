import 'package:dartz/dartz.dart';
import '../entities/event.dart';
import '../repositories/event_repository.dart';

class GetPlayersIdEvents {
  GetPlayersIdEvents({required this.repository});

  final EventRepository repository;

  Future<Either<Exception, List<Event>>> execute({bool? includeAssists, int? offset, int? limit}) {
    return repository.getPlayersIdEvents(includeAssists: includeAssists, offset: offset, limit: limit);
  }
}
