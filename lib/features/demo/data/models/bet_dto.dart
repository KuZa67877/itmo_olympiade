import '../../domain/entities/bet.dart';
import 'price_dto.dart';

class BetDto {
  final int? marketId;
  final String? marketName;
  final List<PriceDto>? odds;

  const BetDto({
    this.marketId,
    this.marketName,
    this.odds,
  });

  factory BetDto.fromJson(Map<String, dynamic> json) {
    return BetDto(
      marketId: json['marketId'],
      marketName: json['marketName'],
      odds: (json['odds'] as List<dynamic>?)?.whereType<Map<String, dynamic>>().map(PriceDto.fromJson).toList(),
    );
  }
  Bet toEntity() {
    return Bet(
      marketId: marketId,
      marketName: marketName,
      odds: odds?.map((value) => value.toEntity()).toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'marketId': marketId,
      'marketName': marketName,
      'odds': odds?.map((value) => value.toJson()).toList(),
    };
  }
}
