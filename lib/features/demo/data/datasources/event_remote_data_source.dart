import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/event_dto.dart';

abstract class EventRemoteDataSource {
  Future<List<EventDto>> getPlayersIdEvents({bool? includeAssists, int? offset, int? limit});
}

class EventRemoteDataSourceImpl implements EventRemoteDataSource {
  EventRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<EventDto>> getPlayersIdEvents({bool? includeAssists, int? offset, int? limit}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Players/{id}/events',
      <String, String>{
        'apikey': apiKey,
        if (includeAssists != null) 'includeAssists': includeAssists.toString(),
        if (offset != null) 'offset': offset.toString(),
        if (limit != null) 'limit': limit.toString(),

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(EventDto.fromJson).toList();
  }

}
