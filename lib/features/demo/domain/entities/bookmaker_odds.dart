import 'package:equatable/equatable.dart';
import 'bet.dart';

class BookmakerOdds extends Equatable {
  final int? bookmakerId;
  final String? bookmakerName;
  final List<Bet>? odds;

  const BookmakerOdds({
    this.bookmakerId,
    this.bookmakerName,
    this.odds,
  });

  @override
  List<Object?> get props => <Object?>[
    bookmakerId,
    bookmakerName,
    odds,
  ];
}
