import 'package:flutter/material.dart';
import 'package:note_app/note_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  //supabase setup
  await Supabase.initialize(
    url: "https://ikfsgdarbpkkagpikybg.supabase.co",
    anonKey: "sb_publishable_SJpQpHYNxs5VTWK6xnGhWQ_R4NH_ur5",
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const NotePage(),
    );
  }
}
