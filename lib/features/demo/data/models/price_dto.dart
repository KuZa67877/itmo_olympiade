import '../../domain/entities/price.dart';

class PriceDto {
  final String? name;
  final double? value;
  final double? openingValue;

  const PriceDto({
    this.name,
    this.value,
    this.openingValue,
  });

  factory PriceDto.fromJson(Map<String, dynamic> json) {
    return PriceDto(
      name: json['name'],
      value: (json['value'] as num?)?.toDouble(),
      openingValue: (json['openingValue'] as num?)?.toDouble(),
    );
  }
  Price toEntity() {
    return Price(
      name: name,
      value: value,
      openingValue: openingValue,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'name': name,
      'value': value,
      'openingValue': openingValue,
    };
  }
}
