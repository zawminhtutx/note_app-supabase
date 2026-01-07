import 'package:note_app/note.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class NoteDatabse {
  //Database -> notes
  final database = Supabase.instance.client.from('notes');

  //Create
  Future createNote(Note newNote) async {
    await database.insert(newNote.toMap());
  }

  //Read
  final stream = Supabase.instance.client
      .from('notes')
      .stream(primaryKey: ['id'])
      .map((data) => data.map((noteMap) => Note.formMap(noteMap)).toList());
  //Update
  Future updateNote(Note oldNote, String newContent) async {
    await database.update({'content': newContent}).eq('id', oldNote.id!);
  }

  //Delete
  Future deleteNote(Note note) async {
    await database.delete().eq('id', note.id!);
  }
}
