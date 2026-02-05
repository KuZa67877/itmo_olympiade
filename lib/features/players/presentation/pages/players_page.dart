import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itmo_app/core/widgets/loading_indicator.dart';

import '../../../demo/domain/entities/player_with_team.dart';
import '../bloc/players_bloc.dart';
import '../bloc/players_event.dart';
import '../bloc/players_state.dart';

class PlayersPage extends StatelessWidget {
  const PlayersPage({super.key});

  String _teamLabel(PlayerWithTeam item) {
    final dynamic team = item.team;
    if (team is Map) return team['name']?.toString() ?? '-';
    return team?.toString() ?? '-';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Игроки')),
      body: BlocBuilder<PlayersBloc, PlayersState>(
        builder: (context, state) {
          return Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8),
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Поиск игрока',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => context.read<PlayersBloc>().add(SearchPlayers(value)),
                ),
              ),
              if (state.isLoading) const LoadingIndicator(),
              Expanded(
                child: ListView.builder(
                  itemCount: state.items.length,
                  itemBuilder: (_, index) {
                    final item = state.items[index];
                    return ListTile(
                      title: Text(item.name ?? '-'),
                      subtitle: Text(_teamLabel(item)),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
