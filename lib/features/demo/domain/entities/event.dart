import 'package:equatable/equatable.dart';

class Event extends Equatable {
  final int? id;
  final int? teamId;
  final int? elapsed;
  final int? extra;
  final int? type;
  final String? name;
  final dynamic player;
  final dynamic assistPlayer;

  const Event({
    this.id,
    this.teamId,
    this.elapsed,
    this.extra,
    this.type,
    this.name,
    this.player,
    this.assistPlayer,
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    teamId,
    elapsed,
    extra,
    type,
    name,
    player,
    assistPlayer,
  ];
}
