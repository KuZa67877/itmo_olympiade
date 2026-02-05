import 'package:equatable/equatable.dart';

class Bookmaker extends Equatable {
  final int? id;
  final String? bookmakerName;

  const Bookmaker({
    this.id,
    this.bookmakerName,
  });

  @override
  List<Object?> get props => <Object?>[
    id,
    bookmakerName,
  ];
}
