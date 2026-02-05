import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itmo_app/core/theme/theme_cubit.dart';
import 'package:itmo_app/core/widgets/error_banner.dart';
import 'package:itmo_app/core/widgets/loading_indicator.dart';
import 'package:itmo_app/features/filters/presentation/pages/filters_page.dart';
import 'package:itmo_app/features/players/presentation/pages/players_page.dart';
import 'package:itmo_app/features/teams/presentation/bloc/teams_bloc.dart';
import 'package:itmo_app/features/teams/presentation/bloc/teams_event.dart';
import 'package:itmo_app/features/teams/presentation/pages/teams_page.dart';


import '../bloc/matches_bloc.dart';
import '../bloc/matches_event.dart';
import '../bloc/matches_state.dart';
import '../widgets/matches_card.dart';
import '../widgets/matches_search_field.dart';
import 'matches_details_page.dart';

class MatchesPage extends StatelessWidget {
  const MatchesPage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
        actions: <Widget>[
          IconButton(
            onPressed: () => context.read<ThemeCubit>().toggle(),
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: BlocBuilder<MatchesBloc, MatchesState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const LoadingIndicator();
          }
          return Column(
            children: <Widget>[
              if (state.error != null) ErrorBanner(message: state.error!),
              if (state.fromCache)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text('Показаны данные из кэша'),
                ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: MatchesSearchField(
                  onChanged: (value) => context.read<MatchesBloc>().add(
                        SearchMatchesEvent(value),
                      ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          final result = await Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => FiltersPage(
                                leagues: state.leagues,
                                teams: state.teams,
                                leagueId: state.leagueId,
                                teamId: state.teamId,
                                rangeDays: state.rangeDays,
                                archive: state.archive,
                              ),
                            ),
                          );
                          if (result is FiltersResult) {
                            context.read<MatchesBloc>().add(
                                  ApplyMatchesFilters(
                                    leagueId: result.leagueId,
                                    teamId: result.teamId,
                                    rangeDays: result.rangeDays,
                                    archive: result.archive,
                                  ),
                                );
                          }
                        },
                        child: const Text('Фильтры'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          context.read<TeamsBloc>().add(LoadTeams());
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const TeamsPage()),
                          );
                        },
                        child: const Text('Команды'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => const PlayersPage()),
                          );
                        },
                        child: const Text('Игроки'),
                      ),
                    ),
                  ],
                ),
              ),
              if(state.items.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: state.filtered.length,
                  itemBuilder: (context, index) {
                    final item = state.filtered[index];
                    return MatchesCard(
                      item: item,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => MatchesDetailsPage(item: item),
                        ),
                      ),
                    );
                  },
                ),
              ),
              Expanded(child: Center(child: Text("Матчей с таким фильтром не нашлось("),),)
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<MatchesBloc>().add(LoadMatches()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
