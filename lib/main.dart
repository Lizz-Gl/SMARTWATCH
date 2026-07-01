import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'models/note.dart';
import 'widgets/watch_container.dart';
import 'screens/note_list_screen.dart';
import 'screens/note_detail_screen.dart';
import 'screens/note_form_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const SmartWatchNotesApp());
}

class SmartWatchNotesApp extends StatelessWidget {
  const SmartWatchNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartWatch Notes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,

        brightness: Brightness.light,

        fontFamily: 'sans-serif',

        scaffoldBackgroundColor: const Color(0xFFFDF7FF),

        colorScheme: const ColorScheme.light(
          primary: Color(0xFFB8C0FF),
          secondary: Color(0xFFFFD6E7),
          surface: Color(0xFFFFFFFF),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          foregroundColor: Color(0xFF444444),
        ),

        cardTheme: CardThemeData(
          color: const Color(0xFFFFFBFE),
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: Color(0xFFB8C0FF), width: 2),
          ),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFB8C0FF),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),

        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            color: Color(0xFF444444),
            fontWeight: FontWeight.bold,
          ),
          titleLarge: TextStyle(
            color: Color(0xFF555555),
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: TextStyle(color: Color(0xFF666666)),
          bodyMedium: TextStyle(color: Color(0xFF888888)),
        ),
      ),
      home: const HomePage(),
    );
  }
}

enum AppScreen { list, detail, form }

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Note> _notes = List.from(initialNotes);

  AppScreen _screen = AppScreen.list;
  String? _activeNoteId;

  Note? get _activeNote {
    if (_activeNoteId == null) return null;

    try {
      return _notes.firstWhere((n) => n.id == _activeNoteId);
    } catch (_) {
      return _notes.isNotEmpty ? _notes.first : null;
    }
  }

  void _navigateTo(AppScreen screen, {String? noteId}) {
    setState(() {
      if (noteId != null) {
        _activeNoteId = noteId;
      }
      _screen = screen;
    });
  }

  void _addNote({
    required String title,
    required String content,
    required Color color,
  }) {
    final now = DateTime.now();

    final newNote = Note(
      id: now.millisecondsSinceEpoch.toString(),
      title: title,
      content: content,
      date:
          '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}',
      color: color,
    );

    setState(() {
      _notes = [newNote, ..._notes];

      _screen = AppScreen.list;
    });
  }

  void _deleteNote(String id) {
    setState(() {
      _notes = _notes.where((n) => n.id != id).toList();
      _screen = AppScreen.list;
    });
  }

  Widget _buildCurrentScreen() {
    switch (_screen) {
      case AppScreen.list:
        return NoteListScreen(
          key: const ValueKey('list'),
          notes: _notes,
          onSelect: (id) => _navigateTo(AppScreen.detail, noteId: id),
          onAdd: () => _navigateTo(AppScreen.form),
        );

      case AppScreen.detail:
        if (_activeNote == null) {
          return NoteListScreen(
            key: const ValueKey('list'),
            notes: _notes,
            onSelect: (id) => _navigateTo(AppScreen.detail, noteId: id),
            onAdd: () => _navigateTo(AppScreen.form),
          );
        }

        return NoteDetailScreen(
          key: ValueKey('detail-${_activeNote!.id}'),
          note: _activeNote!,
          onBack: () => _navigateTo(AppScreen.list),
          onDelete: () => _deleteNote(_activeNote!.id),
        );

      case AppScreen.form:
        return NoteFormScreen(
          key: const ValueKey('form'),
          onBack: () => _navigateTo(AppScreen.list),
          onSave: _addNote,
        );
    }
  }

  Offset _slideBegin() {
    switch (_screen) {
      case AppScreen.list:
        return const Offset(-0.15, 0);

      case AppScreen.detail:
        return const Offset(0.15, 0);

      case AppScreen.form:
        return const Offset(0, 0.15);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFE5EC), // rosa pastel
              Color(0xFFE5F4FF), // azul pastel
              Color(0xFFF5E8FF), // lila pastel
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: WatchContainer(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position:
                              Tween<Offset>(
                                begin: _slideBegin(),
                                end: Offset.zero,
                              ).animate(
                                CurvedAnimation(
                                  parent: animation,
                                  curve: Curves.easeOut,
                                ),
                              ),
                          child: child,
                        ),
                      );
                    },
                    child: _buildCurrentScreen(),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
