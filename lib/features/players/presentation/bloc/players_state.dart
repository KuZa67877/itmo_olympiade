import 'package:equatable/equatable.dart';

import '../../../demo/domain/entities/player_with_team.dart';

class PlayersState extends Equatable {
  const PlayersState({
    required this.items,
    required this.isLoading,
  });

  final List<PlayerWithTeam> items;
  final bool isLoading;

  PlayersState copyWith({
    List<PlayerWithTeam>? items,
    bool? isLoading,
  }) {
    return PlayersState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => <Object?>[items, isLoading];

  static PlayersState initial() => const PlayersState(
        items: <PlayerWithTeam>[],
        isLoading: false,
      );
}
