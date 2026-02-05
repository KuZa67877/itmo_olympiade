import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itmo_app/core/widgets/loading_indicator.dart';
import 'package:itmo_app/features/commands/presentation/pages/comands_page.dart';
import 'package:itmo_app/features/demo/domain/entities/league_with_seasons.dart';

import '../bloc/teams_bloc.dart';
import '../bloc/teams_event.dart';
import '../bloc/teams_state.dart';

class TeamsPage extends StatelessWidget {
  const TeamsPage({super.key});

  List<DropdownMenuItem<int>> _leagueItems(List<LeagueWithSeasons> leagues) {
    final Map<int, LeagueWithSeasons> unique = <int, LeagueWithSeasons>{};
    for (final league in leagues) {
      final id = league.id;
      if (id == null) continue;
      unique[id] = league;
    }
    return unique.values
        .map((e) => DropdownMenuItem<int>(
              value: e.id,
              child: Text(e.name ?? 'League'),
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Команды')),
      body: BlocBuilder<TeamsBloc, TeamsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const LoadingIndicator();
          }
          return Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8),
                child: DropdownButtonFormField<int>(
                  isExpanded: true,
                  initialValue: state.leagueId,
                  items: _leagueItems(state.leagues),
                  decoration: const InputDecoration(labelText: 'Лига'),
                  onChanged: (value) => context.read<TeamsBloc>().add(SelectTeamLeague(value)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Поиск команды',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => context.read<TeamsBloc>().add(SearchTeams(value)),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: state.filtered.length,
                  itemBuilder: (_, index) {
                    final item = state.filtered[index];
                    return InkWell(
                      onTap: ()=>  Navigator.of(context).push(MaterialPageRoute(builder: (_) =>  ComandsPage(team: item,))),
                      child: ListTile(
                        leading: item.logoUrl == null
                            ? const Icon(Icons.shield)
                            : Image.network(item.logoUrl!, width: 32, height: 32),
                        title: Text(item.name ?? '-'),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<TeamsBloc>().add(LoadTeams()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
