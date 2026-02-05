import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../demo/domain/entities/league_with_seasons.dart';
import '../../../demo/domain/entities/team.dart';
import '../bloc/filters_bloc.dart';
import '../bloc/filters_event.dart';
import '../bloc/filters_state.dart';

class FiltersResult {
  const FiltersResult({
    required this.leagueId,
    required this.teamId,
    required this.rangeDays,
    required this.archive,
  });

  final int? leagueId;
  final int? teamId;
  final int rangeDays;
  final bool archive;
}

class FiltersPage extends StatelessWidget {
  const FiltersPage({
    super.key,
    required this.leagues,
    required this.teams,
    required this.leagueId,
    required this.teamId,
    required this.rangeDays,
    required this.archive,
  });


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

  List<DropdownMenuItem<int>> _teamItems(List<Team> teams) {
    final Map<int, Team> unique = <int, Team>{};
    for (final team in teams) {
      final id = team.id;
      if (id == null) continue;
      unique[id] = team;
    }
    return unique.values
        .map((e) => DropdownMenuItem<int>(
              value: e.id,
              child: Text(e.name ?? 'Team'),
            ))
        .toList();
  }

  final List<LeagueWithSeasons> leagues;
  final List<Team> teams;
  final int? leagueId;
  final int? teamId;
  final int rangeDays;
  final bool archive;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FiltersBloc()
        ..add(FiltersInit(
          leagueId: leagueId,
          teamId: teamId,
          rangeDays: rangeDays,
          archive: archive,
        )),
      child: BlocConsumer<FiltersBloc, FiltersState>(
        listenWhen: (prev, next) => !prev.submitted && next.submitted,
        listener: (context, state) {
          Navigator.of(context).pop(
            FiltersResult(
              leagueId: state.leagueId,
              teamId: state.teamId,
              rangeDays: state.rangeDays,
              archive: state.archive,
            ),
          );
        },
        builder: (context, state) {
          final leagueItems = _leagueItems(leagues);
          final teamItems = _teamItems(teams);
          final int? leagueValue = leagueItems.any((e) => e.value == state.leagueId) ? state.leagueId : null;
          final int? teamValue = teamItems.any((e) => e.value == state.teamId) ? state.teamId : null;
          return Scaffold(
            appBar: AppBar(title: const Text('Фильтры')),
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: <Widget>[
                DropdownButtonFormField<int>(
                  isExpanded: true,
                  initialValue: leagueValue,
                  items: leagueItems,
                  decoration: const InputDecoration(labelText: 'Лига'),
                  onChanged: (value) => context.read<FiltersBloc>().add(FiltersLeagueChanged(value)),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  isExpanded: true,
                  initialValue: teamValue,
                  items: teamItems,
                  decoration: const InputDecoration(labelText: 'Команда'),
                  onChanged: (value) => context.read<FiltersBloc>().add(FiltersTeamChanged(value)),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  isExpanded: true,
                  initialValue: state.rangeDays,
                  items: const <DropdownMenuItem<int>>[
                    DropdownMenuItem(value: -1, child: Text('Без ограничения по периоду')),
                    DropdownMenuItem(value: 1, child: Text('День')),
                    DropdownMenuItem(value: 2, child: Text('2 дня')),
                    DropdownMenuItem(value: 7, child: Text('Неделя')),
                    DropdownMenuItem(value: 30, child: Text('Месяц')),
                  ],
                  decoration: const InputDecoration(labelText: 'Период'),
                  onChanged: (value) => context.read<FiltersBloc>().add(FiltersRangeChanged(value ?? 2)),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  value: state.archive,
                  title: const Text('Архив (завершенные матчи)'),
                  onChanged: (value) => context.read<FiltersBloc>().add(FiltersArchiveChanged(value)),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => context.read<FiltersBloc>().add(FiltersApplyPressed()),
                  child: const Text('Применить'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
