import 'package:dartz/dartz.dart';
import '../entities/event.dart';

abstract class EventRepository {
  Future<Either<Exception, List<Event>>> getPlayersIdEvents({bool? includeAssists, int? offset, int? limit});
}
