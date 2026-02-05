import 'package:equatable/equatable.dart';

class Season extends Equatable {
  final String? uid;
  final int? year;
  final dynamic league;

  const Season({
    this.uid,
    this.year,
    this.league,
  });

  @override
  List<Object?> get props => <Object?>[
    uid,
    year,
    league,
  ];
}
