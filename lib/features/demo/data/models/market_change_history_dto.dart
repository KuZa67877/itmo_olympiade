import '../../domain/entities/market_change_history.dart';
import 'outcome_changes_dto.dart';

class MarketChangeHistoryDto {
  final int? marketId;
  final String? marketName;
  final List<OutcomeChangesDto>? outcomes;

  const MarketChangeHistoryDto({
    this.marketId,
    this.marketName,
    this.outcomes,
  });

  factory MarketChangeHistoryDto.fromJson(Map<String, dynamic> json) {
    return MarketChangeHistoryDto(
      marketId: json['marketId'],
      marketName: json['marketName'],
      outcomes: (json['outcomes'] as List<dynamic>?)?.whereType<Map<String, dynamic>>().map(OutcomeChangesDto.fromJson).toList(),
    );
  }
  MarketChangeHistory toEntity() {
    return MarketChangeHistory(
      marketId: marketId,
      marketName: marketName,
      outcomes: outcomes?.map((value) => value.toEntity()).toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'marketId': marketId,
      'marketName': marketName,
      'outcomes': outcomes?.map((value) => value.toJson()).toList(),
    };
  }
}
