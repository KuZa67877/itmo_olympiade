import 'package:equatable/equatable.dart';

class OddsValueChange extends Equatable {
  final int? elapsedSeconds;
  final String? createdTime;
  final double? value;

  const OddsValueChange({
    this.elapsedSeconds,
    this.createdTime,
    this.value,
  });

  @override
  List<Object?> get props => <Object?>[
    elapsedSeconds,
    createdTime,
    value,
  ];
}
