import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_cubit.dart';
import 'di/injector.dart';
import 'features/demo/data/datasources/game_remote_data_source.dart';
import 'features/demo/data/datasources/league_with_seasons_remote_data_source.dart';
import 'features/demo/data/datasources/team_remote_data_source.dart';
import 'features/demo/data/datasources/player_with_team_remote_data_source.dart';
import 'features/demo/data/repositories/game_repository_impl.dart';
import 'features/demo/data/repositories/league_with_seasons_repository_impl.dart';
import 'features/demo/data/repositories/team_repository_impl.dart';
import 'features/demo/data/repositories/player_with_team_repository_impl.dart';
import 'features/demo/domain/repositories/game_repository.dart';
import 'features/demo/domain/repositories/league_with_seasons_repository.dart';
import 'features/demo/domain/repositories/team_repository.dart';
import 'features/demo/domain/repositories/player_with_team_repository.dart';
import 'features/demo/domain/usecases/get_games_list.dart';
import 'features/demo/domain/usecases/get_leagues.dart';
import 'features/demo/domain/usecases/get_teams_list.dart';
import 'features/demo/domain/usecases/get_players_find.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/presentation/pages/auth_page.dart';
import 'features/matches/presentation/bloc/matches_bloc.dart';
import 'features/matches/presentation/bloc/matches_event.dart';
import 'features/matches/presentation/pages/matches_page.dart';
import 'features/players/presentation/bloc/players_bloc.dart';
import 'features/teams/presentation/bloc/teams_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initInjector();

  final GetIt sl = GetIt.instance;
  sl.registerLazySingleton<GameRemoteDataSource>(
    () => GameRemoteDataSourceImpl(
      client: sl<http.Client>(),
      baseUrl: AppConstants.baseUrl,
      apiKey: AppConstants.apiKey,
    ),
  );
  sl.registerLazySingleton<LeagueWithSeasonsRemoteDataSource>(
    () => LeagueWithSeasonsRemoteDataSourceImpl(
      client: sl<http.Client>(),
      baseUrl: AppConstants.baseUrl,
      apiKey: AppConstants.apiKey,
    ),
  );
  sl.registerLazySingleton<TeamRemoteDataSource>(
    () => TeamRemoteDataSourceImpl(
      client: sl<http.Client>(),
      baseUrl: AppConstants.baseUrl,
      apiKey: AppConstants.apiKey,
    ),
  );
  sl.registerLazySingleton<PlayerWithTeamRemoteDataSource>(
    () => PlayerWithTeamRemoteDataSourceImpl(
      client: sl<http.Client>(),
      baseUrl: AppConstants.baseUrl,
      apiKey: AppConstants.apiKey,
    ),
  );
  sl.registerLazySingleton<GameRepository>(
    () => GameRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<LeagueWithSeasonsRepository>(
    () => LeagueWithSeasonsRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<TeamRepository>(
    () => TeamRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<PlayerWithTeamRepository>(
    () => PlayerWithTeamRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerFactory(() => GetGamesList(repository: sl()));
  sl.registerFactory(() => GetLeagues(repository: sl()));
  sl.registerFactory(() => GetTeamsList(repository: sl()));
  sl.registerFactory(() => GetPlayersFind(repository: sl()));
  sl.registerFactory(
    () => MatchesBloc(
      getGamesList: sl(),
      getLeagues: sl(),
      getTeamsList: sl(),
      prefs: sl(),
    ),
  );
  sl.registerFactory(() => TeamsBloc(getTeamsList: sl(), getLeagues: sl()));
  sl.registerFactory(() => PlayersBloc(getPlayersFind: sl()));
  sl.registerFactory(() => AuthBloc());

  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(),
        ),
        BlocProvider(
          create: (_) => GetIt.instance<MatchesBloc>()..add(LoadMatches()),
        ),
        BlocProvider(
          create: (_) => GetIt.instance<TeamsBloc>(),
        ),
        BlocProvider(
          create: (_) => GetIt.instance<PlayersBloc>(),
        ),
        BlocProvider(
          create: (_) => GetIt.instance<AuthBloc>(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, mode) {
          return MaterialApp(
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: mode,
            home: Builder(
              builder: (context) => AuthPage(
                onSuccess: () => Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) =>  MatchesPage(onToggleTheme: () => context.read<ThemeCubit>().toggle(),),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
