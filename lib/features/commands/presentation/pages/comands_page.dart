import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itmo_app/features/demo/domain/entities/team.dart';
import 'package:itmo_app/features/teams/presentation/bloc/teams_bloc.dart';
import 'package:itmo_app/features/teams/presentation/bloc/teams_event.dart';

class ComandsPage extends StatelessWidget {
  final Team team;
  const ComandsPage({super.key, required this.team});

  @override
  Widget build(BuildContext context) {
    context.read<TeamsBloc>().add(LoadCommand(team.id!));
    return Scaffold(appBar: AppBar(title: Text(team.name ?? 'Команда'),),
    body:Column(children: [Text('Hi')],));
  }
}