import 'package:flutter/material.dart';

class NoteFormScreen extends StatefulWidget {
  final VoidCallback onBack;

  final Function({
    required String title,
    required String content,
    required Color color,
  })
  onSave;

  const NoteFormScreen({super.key, required this.onBack, required this.onSave});

  @override
  State<NoteFormScreen> createState() => _NoteFormScreenState();
}

class _NoteFormScreenState extends State<NoteFormScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  Color selectedColor = const Color(0xFFFFD6E8);

  final List<Color> pastelColors = [
    Color(0xFFFFD6E8),
    Color(0xFFD6F4FF),
    Color(0xFFD8F8E1),
    Color(0xFFE9D5FF),
    Color(0xFFFFF3C4),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FC),
      appBar: AppBar(
        title: const Text("Nueva Nota"),
        backgroundColor: selectedColor,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Título",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: contentController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Contenido",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              children: pastelColors.map((color) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedColor = color;
                    });
                  },
                  child: CircleAvatar(
                    backgroundColor: color,
                    radius: 16,
                    child: selectedColor == color
                        ? const Icon(Icons.check, size: 18)
                        : null,
                  ),
                );
              }).toList(),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  widget.onSave(
                    title: titleController.text,
                    content: contentController.text,
                    color: selectedColor,
                  );
                },
                child: const Text("Guardar"),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: widget.onBack,
                child: const Text("Cancelar"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
