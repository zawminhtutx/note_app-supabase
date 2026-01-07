import 'package:flutter/material.dart';
import 'package:note_app/note.dart';
import 'package:note_app/note_databse.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  //notes db
  final notesDatabse = NoteDatabse();

  //text Controller
  final noteController = TextEditingController();

  //user want to add new note
  void addNewNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Note'),
        content: TextField(controller: noteController),
        actions: [
          //Cancel button
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Cancle'),
          ),
          //Save button
          TextButton(
            onPressed: () {
              //create new note
              final newNote = Note(content: noteController.text);
              //save in db
              notesDatabse.createNote(newNote);
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  //user want to update note
  void updateNewNote(Note note) {
    //pre-fill text controller with existing one
    noteController.text = note.content!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Update Note'),
        content: TextField(controller: noteController),
        actions: [
          //Cancel button
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Cancle'),
          ),
          //Save button
          TextButton(
            onPressed: () {
              //update in db
              notesDatabse.updateNote(note, noteController.text);
              Navigator.pop(context);
              noteController.clear();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  //user want to delete note
  void deleteNewNote(Note note) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Note'),
        // content: TextField(controller: noteController),
        actions: [
          //Cancel button
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Cancle'),
          ),
          //Save button
          TextButton(
            onPressed: () {
              //save in db
              notesDatabse.deleteNote(note);
              Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  //Build UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //App Bar
      appBar: AppBar(title: Center(child: const Text('Notes'))),
      //Stream Builder
      body: StreamBuilder(
        //listens to the stream
        stream: notesDatabse.stream,
        //to build our UI...
        builder: (context, snapshot) {
          //loading...
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          //loaded
          final notes = snapshot.data!;

          //list of note UI
          return ListView.builder(
            itemCount: notes.length,
            itemBuilder: (context, index) {
              //get each note
              final note = notes[index];

              //list title UI
              return ListTile(
                title: Text(note.content!),
                trailing: SizedBox(
                  width: 100,
                  child: Row(
                    children: [
                      //update button icon
                      IconButton(
                        onPressed: () => updateNewNote(note),
                        icon: Icon(Icons.edit, color: Colors.blue),
                      ),
                      //delete button icon
                      IconButton(
                        onPressed: () => deleteNewNote(note),
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      //Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          addNewNote();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
