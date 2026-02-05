import '../../domain/entities/outcome_changes.dart';
import 'odds_value_change_dto.dart';

class OutcomeChangesDto {
  final int? outcomeId;
  final String? outcomeName;
  final List<OddsValueChangeDto>? changes;

  const OutcomeChangesDto({
    this.outcomeId,
    this.outcomeName,
    this.changes,
  });

  factory OutcomeChangesDto.fromJson(Map<String, dynamic> json) {
    return OutcomeChangesDto(
      outcomeId: json['outcomeId'],
      outcomeName: json['outcomeName'],
      changes: (json['changes'] as List<dynamic>?)?.whereType<Map<String, dynamic>>().map(OddsValueChangeDto.fromJson).toList(),
    );
  }
  OutcomeChanges toEntity() {
    return OutcomeChanges(
      outcomeId: outcomeId,
      outcomeName: outcomeName,
      changes: changes?.map((value) => value.toEntity()).toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'outcomeId': outcomeId,
      'outcomeName': outcomeName,
      'changes': changes?.map((value) => value.toJson()).toList(),
    };
  }
}
