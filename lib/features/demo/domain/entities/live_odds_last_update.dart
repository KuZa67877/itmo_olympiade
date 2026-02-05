import 'package:equatable/equatable.dart';

class LiveOddsLastUpdate extends Equatable {
  final int? gameId;
  final String? lastUpdate;

  const LiveOddsLastUpdate({
    this.gameId,
    this.lastUpdate,
  });

  @override
  List<Object?> get props => <Object?>[
    gameId,
    lastUpdate,
  ];
}
