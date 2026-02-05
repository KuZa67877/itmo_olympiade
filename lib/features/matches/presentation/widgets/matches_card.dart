import 'package:flutter/material.dart';

import '../../../demo/domain/entities/game.dart';

class MatchesCard extends StatelessWidget {
  const MatchesCard({super.key, required this.item, required this.onTap});

  final Game item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String home = item.homeTeam?.name ?? 'Home';
    final String away = item.awayTeam?.name ?? 'Away';
    final String score = '${item.homeResult ?? '-'}:${item.awayResult ?? '-'}';
    final String league = _leagueName(item);
    final String country = _countryName(item);
    final String odds = _oddsText(item);
    return ListTile(
      isThreeLine: true,
      minLeadingWidth: 72,
      leading: SizedBox(
        width: 72,
        child: Row(
          children: <Widget>[
            CircleAvatar(
              radius: 16,
              backgroundImage: item.homeTeam?.logoUrl == null ? null : NetworkImage(item.homeTeam!.logoUrl!),
              child: item.homeTeam?.logoUrl == null ? const Icon(Icons.shield, size: 16) : null,
            ),
            const SizedBox(width: 6),
            CircleAvatar(
              radius: 16,
              backgroundImage: item.awayTeam?.logoUrl == null ? null : NetworkImage(item.awayTeam!.logoUrl!),
              child: item.awayTeam?.logoUrl == null ? const Icon(Icons.shield, size: 16) : null,
            ),
          ],
        ),
      ),
      title: Text('$home — $away', overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(_formatDate(item.date)),
          Text(item.statusName ?? '-'),
          if (league.isNotEmpty || country.isNotEmpty)
            Wrap(
              spacing: 6,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                const Icon(Icons.emoji_events, size: 14),
                Text('$league', overflow: TextOverflow.ellipsis),
                const Icon(Icons.flag, size: 14),
                Text('$country', overflow: TextOverflow.ellipsis),
              ],
            ),
          if (odds.isNotEmpty) Text('1X2: $odds'),
        ],
      ),
      trailing: Text(score),
      onTap: onTap,
    );
  }

  String _formatDate(String? value) {
    if (value == null || value.isEmpty) return '-';
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return value;
    final two = (int v) => v.toString().padLeft(2, '0');
    return '${parsed.year}-${two(parsed.month)}-${two(parsed.day)} ${two(parsed.hour)}:${two(parsed.minute)}';
  }

  String _leagueName(Game game) {
    final dynamic league = game.season?.league;
    if (league is Map) return league['name']?.toString() ?? '';
    return league?.toString() ?? '';
  }

  String _countryName(Game game) {
    final dynamic league = game.season?.league;
    if (league is Map) return league['country']?.toString() ?? '';
    return '';
  }

  String _oddsText(Game game) {
    final bets = game.odds;
    if (bets == null || bets.isEmpty) return '';
    dynamic bet;
    for (final b in bets) {
      final name = (b.marketName ?? '').toLowerCase();
      if (name.contains('1x2')) {
        bet = b;
        break;
      }
    }
    bet ??= bets.first;
    final prices = bet.odds;
    if (prices == null || prices.isEmpty) return '';
    final String a = prices.isNotEmpty ? (prices[0].value?.toStringAsFixed(2) ?? '-') : '-';
    final String b = prices.length > 1 ? (prices[1].value?.toStringAsFixed(2) ?? '-') : '-';
    final String c = prices.length > 2 ? (prices[2].value?.toStringAsFixed(2) ?? '-') : '-';
    return '$a / $b / $c';
  }
}
