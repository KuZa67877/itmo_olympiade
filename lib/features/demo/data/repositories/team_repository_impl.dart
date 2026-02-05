import 'package:dartz/dartz.dart';
import '../models/team_dto.dart';
import '../datasources/team_remote_data_source.dart';
import '../../domain/entities/team.dart';
import '../../domain/repositories/team_repository.dart';

class TeamRepositoryImpl implements TeamRepository {
  TeamRepositoryImpl({required this.remoteDataSource});

  final TeamRemoteDataSource remoteDataSource;

  @override
  Future<Either<Exception, List<Team>>> getTeamsList({String? name, String? country, int? offset, int? limit}) async {
    try {
      final List<TeamDto> dtos = await remoteDataSource.getTeamsList(name: name, country: country, offset: offset, limit: limit);
      final List<Team> entities = dtos.map((dto) => dto.toEntity()).toList();
      return Right(entities);
    } catch (error) {
      return Left(Exception(error.toString()));
    }
  }
    @override
    Future<List<String>> getTeam({int? id}) async {

      final players = await remoteDataSource.getTeam(id: id) as List<String>;
     try{
      return players;
     }catch(e){
      print(e);

     }
     return [];
      
   
  }

}
