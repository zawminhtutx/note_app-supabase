class Note {
  int? id;
  String? content;
  Note({this.id, required this.content});
  /*

  e.g map <--> note
    {
      'id': 1
      'content': 'Hello'
    
    }
    Note(
      'id': 1
      'content': 'Hello"
    )
  */

  // map -> note
  factory Note.formMap(Map<String, dynamic> map) {
    return Note(id: map['id'] as int, content: map['content'] as String);
  }
  // note -> map
  Map<String, dynamic> toMap() {
    return {'content': content};
  }
}
