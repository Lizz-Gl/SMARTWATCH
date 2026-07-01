import 'package:flutter/material.dart';
import '../models/note.dart';

class NoteListScreen extends StatelessWidget {
  final List<Note> notes;
  final Function(String) onSelect;
  final VoidCallback onAdd;

  const NoteListScreen({
    super.key,
    required this.notes,
    required this.onSelect,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(onPressed: onAdd, child: const Text('Nueva Nota')),
    );
  }
}
