import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/game_dto.dart';

abstract class GameRemoteDataSource {
  Future<List<GameDto>> getGamesList({String? id, String? flashId, int? leagueId, String? seasonUid, int? year, DateTime? date, DateTime? from, DateTime? to, int? status, String? homeTeam, String? awayTeam, String? team, String? bothTeams, bool? ended, bool? live, bool? upcoming, bool? today, int? offset, int? limit, int? order, int? timeZone});
}

class GameRemoteDataSourceImpl implements GameRemoteDataSource {
  GameRemoteDataSourceImpl({required this.client, required this.baseUrl, required this.apiKey});

  final http.Client client;
  final String baseUrl;
  final String apiKey;

  @override
  Future<List<GameDto>> getGamesList({String? id, String? flashId, int? leagueId, String? seasonUid, int? year, DateTime? date, DateTime? from, DateTime? to, int? status, String? homeTeam, String? awayTeam, String? team, String? bothTeams, bool? ended, bool? live, bool? upcoming, bool? today, int? offset, int? limit, int? order, int? timeZone}) async {
    final Uri uri = Uri.https(
      baseUrl,
      '/Games/list',
      <String, String>{
        'apikey': apiKey,
        if (id != null) 'Id': id.toString(),
        if (flashId != null) 'FlashId': flashId.toString(),
        if (leagueId != null) 'LeagueId': leagueId.toString(),
        if (seasonUid != null) 'SeasonUid': seasonUid.toString(),
        if (year != null) 'Year': year.toString(),
        if (date != null) 'Date': _formatDate(date),
        if (from != null && from.isBefore(to ?? DateTime.now())) 'From': _formatDate(from),
        //if (to != null && to.isBefore(from ?? DateTime.now())) 'To': _formatDate(to),//TODO надо будет подправить
        if (status != null) 'Status': status.toString(),
        if (homeTeam != null) 'HomeTeam': homeTeam.toString(),
        if (awayTeam != null) 'AwayTeam': awayTeam.toString(),
        if (team != null) 'Team': team.toString(),
        if (bothTeams != null) 'BothTeams': bothTeams.toString(),
        if (ended != null) 'Ended': ended.toString(),
        if (live != null) 'Live': live.toString(),
        if (upcoming != null) 'Upcoming': upcoming.toString(),
        if (today != null) 'Today': today.toString(),
        if (offset != null) 'Offset': offset.toString(),
        if (limit != null) 'Limit': limit.toString(),
        if (order != null) 'Order': order.toString(),
        if (timeZone != null) 'TimeZone': timeZone.toString(),

      },
    );

    final http.Response response = await client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body) as Map<String, dynamic>;
    final List<dynamic> data = (json['data'] as List<dynamic>?) ?? <dynamic>[];
    return data.whereType<Map<String, dynamic>>().map(GameDto.fromJson).toList();
  }

String _formatDate(DateTime date) {
  final String year = date.year.toString();
  final String month = date.month.toString().padLeft(2, '0');
  final String day = date.day.toString().padLeft(2, '0');
  return '$year-$month-$day';
}

}
