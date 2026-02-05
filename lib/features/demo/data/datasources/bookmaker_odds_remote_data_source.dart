import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bookmaker_odds_dto.dart';

abstract class BookmakerOddsRemoteDataSource {
  Future<List<BookmakerOddsDto>> getOddsGameid({String? bookmakerId, bool? opening});
}

class BookmakerOddsRemoteDataSourceImpl implements BookmakerOddsRemoteDataSource {
  BookmakerOddsRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<BookmakerOddsDto>> getOddsGameid({String? bookmakerId, bool? opening}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Odds/{gameId}',
      <String, String>{
        'apikey': apiKey,
        if (bookmakerId != null) 'bookmakerId': bookmakerId.toString(),
        if (opening != null) 'opening': opening.toString(),

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(BookmakerOddsDto.fromJson).toList();
  }

}
