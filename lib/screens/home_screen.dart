import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../models/note.dart';
import 'add_edit_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final storage = StorageService();
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final list = await storage.getNotes();
    setState(() => notes = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quick Notes")),
      body: notes.isEmpty
          ? Center(child: Text("No notes yet. Tap + to add."))
          : ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                return GestureDetector(
                  onLongPress: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text(
                            'Do you wanna delete this message ? ',
                          ),
                          content: Text('${notes[index].title}'),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () async{
                                await storage.deleteNote(notes[index].id);
                                
                                 Navigator.of(context).pop();
                                await _loadNotes();

                              },
                              child: const Text('OK'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  child: Container(
                    height: 80,
                    child: Column(
                      children: [
                        ListTile(
                          title: Text(
                            '${notes[index].title}',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          subtitle: Row(
                            children: [
                              Text(
                                "${notes[index].createdAt}",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w200,
                                ),
                              ),
                              Text(
                                notes[index].content,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w200,
                                ),
                                maxLines: 1,
                              ),
                            ],
                          ),

                          trailing: Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    AddEditScreen(existingNote: notes[index]),
                              ),
                            );
                            _loadNotes();
                          },
                        ),
                        Divider(color: const Color.fromARGB(255, 87, 84, 85)),
                      ],
                    ),
                  ),
                );
              },
              itemCount: notes.length,
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditScreen()),
          );
          _loadNotes();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
