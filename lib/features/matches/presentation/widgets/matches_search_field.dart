import 'package:flutter/material.dart';

class MatchesSearchField extends StatelessWidget {
  const MatchesSearchField({super.key, required this.onChanged});
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: const InputDecoration(
        prefixIcon: Icon(Icons.search),
        hintText: 'Поиск по названию команды',
        border: OutlineInputBorder(),
      ),
      onChanged: onChanged,
    );
  }
}
