import '../../domain/entities/bookmaker_odds.dart';
import 'bet_dto.dart';

class BookmakerOddsDto {
  final int? bookmakerId;
  final String? bookmakerName;
  final List<BetDto>? odds;

  const BookmakerOddsDto({
    this.bookmakerId,
    this.bookmakerName,
    this.odds,
  });

  factory BookmakerOddsDto.fromJson(Map<String, dynamic> json) {
    return BookmakerOddsDto(
      bookmakerId: json['bookmakerId'],
      bookmakerName: json['bookmakerName'],
      odds: (json['odds'] as List<dynamic>?)?.whereType<Map<String, dynamic>>().map(BetDto.fromJson).toList(),
    );
  }
  BookmakerOdds toEntity() {
    return BookmakerOdds(
      bookmakerId: bookmakerId,
      bookmakerName: bookmakerName,
      odds: odds?.map((value) => value.toEntity()).toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'bookmakerId': bookmakerId,
      'bookmakerName': bookmakerName,
      'odds': odds?.map((value) => value.toJson()).toList(),
    };
  }
}
