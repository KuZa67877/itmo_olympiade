import '../../domain/entities/event.dart';

class EventDto {
  final int? id;
  final int? teamId;
  final int? elapsed;
  final int? extra;
  final int? type;
  final String? name;
  final dynamic player;
  final dynamic assistPlayer;

  const EventDto({
    this.id,
    this.teamId,
    this.elapsed,
    this.extra,
    this.type,
    this.name,
    this.player,
    this.assistPlayer,
  });

  factory EventDto.fromJson(Map<String, dynamic> json) {
    return EventDto(
      id: json['id'],
      teamId: json['teamId'],
      elapsed: json['elapsed'],
      extra: json['extra'],
      type: json['type'],
      name: json['name'],
      player: json['player'],
      assistPlayer: json['assistPlayer'],
    );
  }
  Event toEntity() {
    return Event(
      id: id,
      teamId: teamId,
      elapsed: elapsed,
      extra: extra,
      type: type,
      name: name,
      player: player,
      assistPlayer: assistPlayer,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'teamId': teamId,
      'elapsed': elapsed,
      'extra': extra,
      'type': type,
      'name': name,
      'player': player,
      'assistPlayer': assistPlayer,
    };
  }
}
