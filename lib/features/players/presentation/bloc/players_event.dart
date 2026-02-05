import 'package:equatable/equatable.dart';

abstract class PlayersEvent extends Equatable {
  const PlayersEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class SearchPlayers extends PlayersEvent {
  const SearchPlayers(this.query);
  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}
