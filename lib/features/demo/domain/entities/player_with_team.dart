import 'package:equatable/equatable.dart';

class PlayerWithTeam extends Equatable {
  final int? id;
  final String? name;
  final dynamic team;

  const PlayerWithTeam({
    this.id,
    this.name,
    this.team,
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    name,
    team,
  ];
}
