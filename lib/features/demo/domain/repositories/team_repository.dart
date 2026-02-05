import 'package:dartz/dartz.dart';
import '../entities/team.dart';

abstract class TeamRepository {
  Future<Either<Exception, List<Team>>> getTeamsList({String? name, String? country, int? offset, int? limit});
    Future<List<String>> getTeam({int? id});
}
