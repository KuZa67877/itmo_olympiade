import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/team_dto.dart';

abstract class TeamRemoteDataSource {
  Future<List<TeamDto>> getTeamsList({String? name, String? country, int? offset, int? limit});
  Future<List<String>> getTeam({int? id});
}

class TeamRemoteDataSourceImpl implements TeamRemoteDataSource {
  TeamRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<TeamDto>> getTeamsList({String? name, String? country, int? offset, int? limit}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Teams/list',
      <String, String>{
        'apikey': apiKey,
        if (name != null) 'Name': name.toString(),
        if (country != null) 'Country': country.toString(),
        if (offset != null) 'Offset': offset.toString(),
        if (limit != null) 'Limit': limit.toString(),

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(TeamDto.fromJson).toList();
  }

  @override
   Future<List<String>> getTeam({int? id}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Teams/${id}',
      <String, String>{
        'apikey': apiKey,

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;

      final List<dynamic> play =  (json['data']['players'].toList());
      List<Map<String, dynamic>> mapList = play.map((item) {
  return item as Map<String, dynamic>;
}).toList();
      final List<String> players = mapList.map((item) => item['name'].toString()).toList();
       print(players);


  return players;
  }

}
