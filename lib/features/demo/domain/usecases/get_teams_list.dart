import 'package:dartz/dartz.dart';
import '../entities/team.dart';
import '../repositories/team_repository.dart';

class GetTeamsList {
  GetTeamsList({required this.repository});

  final TeamRepository repository;

  Future<Either<Exception, List<Team>>> execute({String? name, String? country, int? offset, int? limit}) {
    return repository.getTeamsList(name: name, country: country, offset: offset, limit: limit);
  }
   Future<List<String>> executeTeam({int? id}) {
    final players =  repository.getTeam(id: id);
    print(players);
    return players;
  }
}
