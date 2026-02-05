import '../../domain/entities/odds_value_change.dart';

class OddsValueChangeDto {
  final int? elapsedSeconds;
  final String? createdTime;
  final double? value;

  const OddsValueChangeDto({
    this.elapsedSeconds,
    this.createdTime,
    this.value,
  });

  factory OddsValueChangeDto.fromJson(Map<String, dynamic> json) {
    return OddsValueChangeDto(
      elapsedSeconds: json['elapsedSeconds'],
      createdTime: json['createdTime'],
      value: (json['value'] as num?)?.toDouble(),
    );
  }
  OddsValueChange toEntity() {
    return OddsValueChange(
      elapsedSeconds: elapsedSeconds,
      createdTime: createdTime,
      value: value,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'elapsedSeconds': elapsedSeconds,
      'createdTime': createdTime,
      'value': value,
    };
  }
}
