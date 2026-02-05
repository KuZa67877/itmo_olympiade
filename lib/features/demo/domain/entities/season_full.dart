import 'package:equatable/equatable.dart';

class SeasonFull extends Equatable {
  final String? uid;
  final int? year;
  final dynamic league;
  final String? dateStart;
  final String? dateEnd;
  final String? flashScoreId;

  const SeasonFull({
    this.uid,
    this.year,
    this.league,
    this.dateStart,
    this.dateEnd,
    this.flashScoreId,
  });

  @override
  List<Object?> get props => <Object?>[
    uid,
    year,
    league,
    dateStart,
    dateEnd,
    flashScoreId,
  ];
}
