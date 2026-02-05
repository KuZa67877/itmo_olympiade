import '../../domain/entities/player_with_team.dart';

class PlayerWithTeamDto {
  final int? id;
  final String? name;
  final dynamic team;

  const PlayerWithTeamDto({
    this.id,
    this.name,
    this.team,
  });

  factory PlayerWithTeamDto.fromJson(Map<String, dynamic> json) {
    return PlayerWithTeamDto(
      id: json['id'],
      name: json['name'],
      team: json['team'],
    );
  }
  PlayerWithTeam toEntity() {
    return PlayerWithTeam(
      id: id,
      name: name,
      team: team,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'team': team,
    };
  }
}
