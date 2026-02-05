import '../../domain/entities/live_odds_last_update.dart';

class LiveOddsLastUpdateDto {
  final int? gameId;
  final String? lastUpdate;

  const LiveOddsLastUpdateDto({
    this.gameId,
    this.lastUpdate,
  });

  factory LiveOddsLastUpdateDto.fromJson(Map<String, dynamic> json) {
    return LiveOddsLastUpdateDto(
      gameId: json['gameId'],
      lastUpdate: json['lastUpdate'],
    );
  }
  LiveOddsLastUpdate toEntity() {
    return LiveOddsLastUpdate(
      gameId: gameId,
      lastUpdate: lastUpdate,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'gameId': gameId,
      'lastUpdate': lastUpdate,
    };
  }
}
