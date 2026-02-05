import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/live_odds_last_update_dto.dart';

abstract class LiveOddsLastUpdateRemoteDataSource {
  Future<List<LiveOddsLastUpdateDto>> getOddsLiveChangesUpdatesOnly({required String gameId});
}

class LiveOddsLastUpdateRemoteDataSourceImpl implements LiveOddsLastUpdateRemoteDataSource {
  LiveOddsLastUpdateRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<LiveOddsLastUpdateDto>> getOddsLiveChangesUpdatesOnly({required String gameId}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Odds/live-changes/updates-only',
      <String, String>{
        'apikey': apiKey,
        'gameId': gameId.toString(),

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(LiveOddsLastUpdateDto.fromJson).toList();
  }

}
