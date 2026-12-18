import 'package:flutter/material.dart';

import 'home_screen.dart';

// The entry point: Flutter starts the app by running main().
void main() {
  runApp(const TodoApp());
}

// The root widget. It is Stateless because it never changes:
// it only sets the app's title, colors and first screen.
class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  // build() describes what this widget looks like.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const HomeScreen(),
    );
  }
}
