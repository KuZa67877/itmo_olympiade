import 'package:equatable/equatable.dart';
import 'odds_value_change.dart';

class OutcomeChanges extends Equatable {
  final int? outcomeId;
  final String? outcomeName;
  final List<OddsValueChange>? changes;

  const OutcomeChanges({
    this.outcomeId,
    this.outcomeName,
    this.changes,
  });

  @override
  List<Object?> get props => <Object?>[
    outcomeId,
    outcomeName,
    changes,
  ];
}
