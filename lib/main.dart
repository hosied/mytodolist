import 'package:flutter/material.dart';

import 'add_task_screen.dart';
import 'home_screen.dart';
import 'task.dart';

// The entry point: Flutter starts the app by running main().
void main() {
  runApp(const TodoApp());
}

// The root widget. It is Stateful because it remembers whether the app
// is in light or dark mode, and the whole app must redraw when that changes.
class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  // Creates the State object that holds the current theme mode.
  @override
  State<TodoApp> createState() => _TodoAppState();
}

// The State object: keeps the theme mode and the route table.
class _TodoAppState extends State<TodoApp> {
  // The current theme mode. The app starts in light mode.
  ThemeMode _themeMode = ThemeMode.light;

  // Switches between light and dark. HomeScreen calls this from its
  // AppBar button; setState makes MaterialApp redraw with the new theme.
  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  // Builds the app's look for light or dark mode,
  // so both themes share the same settings.
  ThemeData _buildTheme(Brightness brightness) {
    return ThemeData(
      colorSchemeSeed: Colors.teal, // every color is generated from this one
      brightness: brightness, // light or dark version of those colors
      appBarTheme: const AppBarTheme(centerTitle: true), // titles centered
      // Every TextField in the app gets a box border, without repeating it.
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }

  // Sets up the app: title, both themes, which one is on, and the routes.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      // Which theme to use now. MaterialApp animates the switch for us.
      themeMode: _themeMode,
      // Named routes: each screen has a name, and Navigator.pushNamed
      // opens a screen by that name. '/' is the first screen.
      initialRoute: HomeScreen.routeName,
      routes: {
        // Screen 1. It gets the function that switches the theme.
        HomeScreen.routeName: (context) =>
            HomeScreen(onToggleTheme: _toggleTheme),
        // Screen 2. The task to edit arrives as the route's "arguments";
        // when adding, there are no arguments, so task is null.
        AddTaskScreen.routeName: (context) => AddTaskScreen(
              task: ModalRoute.of(context)!.settings.arguments as Task?,
            ),
      },
    );
  }
}
