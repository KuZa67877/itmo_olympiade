import 'package:equatable/equatable.dart';
import 'package:itmo_app/features/demo/domain/entities/player_with_team.dart';

class Team extends Equatable {
  final int? id;
  final String? name;
  final String? flashId;
  final String? logoUrl;
  final dynamic country;
  final List<String>? players;

  const Team({
    this.id,
    this.name,
    this.flashId,
    this.logoUrl,
    this.country,
    this.players
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    name,
    flashId,
    logoUrl,
    country,
    players
  ];
}
