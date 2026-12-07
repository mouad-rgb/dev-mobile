import 'package:flutter/material.dart';
import '../models/genre.dart';

class GenreDropdown extends StatelessWidget {
  final List<Genre> genres;
  final Genre? selected;
  final ValueChanged<Genre?> onChanged;

  const GenreDropdown({
    super.key,
    required this.genres,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButton<int>(
      isExpanded: true,
      value: selected?.id ?? 0,
      items: [
        const DropdownMenuItem(value: 0, child: Text('Tous les genres')),
        ...genres.map((g) => DropdownMenuItem(value: g.id, child: Text(g.name))),
      ],
      onChanged: (id) {
        if (id == null) return;
        onChanged(id == 0 ? null : genres.firstWhere((g) => g.id == id));
      },
    );
  }
}