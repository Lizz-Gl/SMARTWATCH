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
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      appBar: AppBar(
        title: const Text("🌸 Mis Notas"),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFD6E8),
      ),

      body: notes.isEmpty
          ? const Center(
              child: Text(
                "No hay notas.\nPulsa + para crear una.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];

                return Card(
                  color: note.color,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.sticky_note_2_rounded,
                      color: Colors.black87,
                    ),
                    title: Text(
                      note.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      note.content,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => onSelect(note.id),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFD6F4FF),
        onPressed: onAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
