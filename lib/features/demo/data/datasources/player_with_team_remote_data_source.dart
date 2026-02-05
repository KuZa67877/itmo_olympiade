import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/player_with_team_dto.dart';

abstract class PlayerWithTeamRemoteDataSource {
  Future<List<PlayerWithTeamDto>> getPlayersFind({required String name});
}

class PlayerWithTeamRemoteDataSourceImpl implements PlayerWithTeamRemoteDataSource {
  PlayerWithTeamRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<PlayerWithTeamDto>> getPlayersFind({required String name}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Players/find',
      <String, String>{
        'apikey': apiKey,
        'name': name.toString(),

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(PlayerWithTeamDto.fromJson).toList();
  }

}
