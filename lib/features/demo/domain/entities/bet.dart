import 'package:equatable/equatable.dart';
import 'price.dart';

class Bet extends Equatable {
  final int? marketId;
  final String? marketName;
  final List<Price>? odds;

  const Bet({
    this.marketId,
    this.marketName,
    this.odds,
  });

  @override
  List<Object?> get props => <Object?>[
    marketId,
    marketName,
    odds,
  ];
}
