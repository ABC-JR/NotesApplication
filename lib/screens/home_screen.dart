import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/note.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final storage = StorageService();
  List<Note> notes = [];

  @override void initState() { super.initState(); _loadNotes(); }

  Future<void> _loadNotes() async {
    final list = await storage.getNotes();
    setState(() => notes = list);
  }

  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quick Notes")),
      body: const Center(child: Text("No notes yet. Tap + to add.")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(context, MaterialPageRoute(builder: (_) => const AddEditScreen()));
          _loadNotes();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
