import 'package:flutter/material.dart';

class Note {
  final String id;
  final String title;
  final String content;
  final String date;
  final Color color;

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.color,
  });
}

final List<Note> initialNotes = [];
