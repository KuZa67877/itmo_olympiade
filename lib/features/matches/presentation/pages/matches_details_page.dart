import 'package:flutter/material.dart';

import '../../../demo/domain/entities/game.dart';

class MatchesDetailsPage extends StatelessWidget {
  const MatchesDetailsPage({super.key, required this.item});
  final Game item;

  @override
  Widget build(BuildContext context) {
    final String home = item.homeTeam?.name ?? 'Home';
    final String away = item.awayTeam?.name ?? 'Away';
    
    return Scaffold(
      appBar: AppBar(title: Text('$home — $away')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text('Status: ${item.statusName ?? '-'}'),
      ),
    );
  }
}
