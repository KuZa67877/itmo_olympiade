import '../../domain/entities/team.dart';

class TeamDto {
  final int? id;
  final String? name;
  final String? flashId;
  final String? logoUrl;
  final dynamic country;
  final List<Map<String, dynamic>>? players;

  const TeamDto({
    this.id,
    this.name,
    this.flashId,
    this.logoUrl,
    this.country,
    this.players
  });

  factory TeamDto.fromJson(Map<String, dynamic> json) {
    return TeamDto(
      id: json['id'],
      name: json['name'],
      flashId: json['flashId'],
      logoUrl: json['logoUrl'],
      country: json['country'],
      players: json['players']
    );
  }
  Team toEntity() {
    return Team(
      id: id,
      name: name,
      flashId: flashId,
      logoUrl: logoUrl,
      country: country,
      
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'flashId': flashId,
      'logoUrl': logoUrl,
      'country': country,
    };
  }
}
