import 'package:equatable/equatable.dart';

class Price extends Equatable {
  final String? name;
  final double? value;
  final double? openingValue;

  const Price({
    this.name,
    this.value,
    this.openingValue,
  });

  @override
  List<Object?> get props => <Object?>[
    name,
    value,
    openingValue,
  ];
}
