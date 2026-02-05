import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bookmaker_dto.dart';

abstract class BookmakerRemoteDataSource {
  Future<List<BookmakerDto>> getOddsBookmakers();
}

class BookmakerRemoteDataSourceImpl implements BookmakerRemoteDataSource {
  BookmakerRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<BookmakerDto>> getOddsBookmakers() async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Odds/bookmakers',
      <String, String>{
        'apikey': apiKey,
      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(BookmakerDto.fromJson).toList();
  }

}
