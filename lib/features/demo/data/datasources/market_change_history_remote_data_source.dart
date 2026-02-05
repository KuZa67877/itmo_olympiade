import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/market_change_history_dto.dart';

abstract class MarketChangeHistoryRemoteDataSource {
  Future<List<MarketChangeHistoryDto>> getOddsLiveChangesGameid({String? markets, String? outcomes});
}

class MarketChangeHistoryRemoteDataSourceImpl implements MarketChangeHistoryRemoteDataSource {
  MarketChangeHistoryRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<MarketChangeHistoryDto>> getOddsLiveChangesGameid({String? markets, String? outcomes}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Odds/live-changes/{gameId}',
      <String, String>{
        'apikey': apiKey,
        if (markets != null) 'markets': markets.toString(),
        if (outcomes != null) 'outcomes': outcomes.toString(),

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(MarketChangeHistoryDto.fromJson).toList();
  }

}
