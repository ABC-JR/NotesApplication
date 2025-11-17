import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/note.dart';

class StorageService {
  static const String key = 'notes_list';

  Future<List<Note>> getNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List;

    return decoded.map((e) => Note.fromJson(e)).toList();
  }

  Future<void> saveNotes(List<Note> notes) async {
     final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(notes.map((e) => e.toJson()).toList());
    await prefs.setString(key, encoded);
  }
  
  Future<void> deleteNote(String id) async {
    final List<Note> notes = await getNotes();

    notes.removeWhere((note) => note.id == id);

    await saveNotes(notes);
  }
}
