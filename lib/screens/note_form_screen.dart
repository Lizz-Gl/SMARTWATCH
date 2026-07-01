import 'package:flutter/material.dart';

class NoteFormScreen extends StatelessWidget {
  final VoidCallback onBack;

  final Function({
    required String title,
    required String content,
    required Color color,
  })
  onSave;

  const NoteFormScreen({super.key, required this.onBack, required this.onSave});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () {
          onSave(
            title: 'Nueva Nota',
            content: 'Contenido',
            color: Colors.green,
          );
        },
        child: const Text('Guardar'),
      ),
    );
  }
}
