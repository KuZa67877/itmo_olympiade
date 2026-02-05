import 'package:equatable/equatable.dart';
import 'outcome_changes.dart';

class MarketChangeHistory extends Equatable {
  final int? marketId;
  final String? marketName;
  final List<OutcomeChanges>? outcomes;

  const MarketChangeHistory({
    this.marketId,
    this.marketName,
    this.outcomes,
  });

  @override
  List<Object?> get props => <Object?>[
    marketId,
    marketName,
    outcomes,
  ];
}
