import '../../domain/entities/bookmaker.dart';

class BookmakerDto {
  final int? id;
  final String? bookmakerName;

  const BookmakerDto({
    this.id,
    this.bookmakerName,
  });

  factory BookmakerDto.fromJson(Map<String, dynamic> json) {
    return BookmakerDto(
      id: json['id'],
      bookmakerName: json['bookmakerName'],
    );
  }
  Bookmaker toEntity() {
    return Bookmaker(
      id: id,
      bookmakerName: bookmakerName,
    );
  }
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'bookmakerName': bookmakerName,
    };
  }
}
