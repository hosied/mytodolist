import 'package:flutter/material.dart';

import 'add_task_screen.dart';
import 'task.dart';

// Screen 1: shows the list of tasks.
// It is Stateful because the list changes (add, tick, edit, delete, undo)
// and the screen must redraw when it does.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.onToggleTheme});

  // The route name used with Navigator.pushNamed (see main.dart).
  static const routeName = '/';

  // A function from main.dart that switches light/dark mode.
  // The theme lives in main.dart because it affects the whole app.
  final VoidCallback onToggleTheme;

  // Creates the State object that holds this screen's changing data.
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// The State object keeps the data (the task list) alive between redraws.
class _HomeScreenState extends State<HomeScreen> {
  // All tasks live here, in memory only. They disappear when the app closes.
  final List<Task> _tasks = [];

  // A key that lets us tell the AnimatedList "a row was added or removed
  // at this position", so it can animate that row in or out.
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  // Opens screen 2 in "add" mode (by its route name) and WAITS for it to close.
  // Whatever that screen passes to Navigator.pop() comes back here.
  Future<void> _openAddTaskScreen() async {
    final Task? newTask =
        await Navigator.pushNamed<Task>(context, AddTaskScreen.routeName);

    // newTask is null if the user pressed the back arrow without saving.
    if (newTask != null) {
      _insertTask(_tasks.length, newTask); // add it at the end
    }
  }

  // Opens screen 2 in "edit" mode for the tapped task, and waits.
  // The task travels to screen 2 as the route's "arguments".
  // If the user saved, copy the new text into the SAME task object,
  // so its checkbox (isDone) is kept instead of being reset.
  Future<void> _openEditScreen(Task task) async {
    final Task? edited = await Navigator.pushNamed<Task>(
      context,
      AddTaskScreen.routeName,
      arguments: task,
    );

    // edited is null if the user went back without pressing Save Changes.
    if (edited != null) {
      setState(() {
        task.title = edited.title;
        task.description = edited.description;
      });
    }
  }

  // Puts a task into the list at a position, and animates its row in.
  // Used both for adding a new task and for Undo after a delete.
  void _insertTask(int index, Task task) {
    // setState tells Flutter "the data changed, please rebuild the screen".
    setState(() => _tasks.insert(index, task));
    _listKey.currentState!.insertItem(index);
  }

  // Flips a task between done and not done.
  void _toggleTask(Task task) {
    setState(() => task.isDone = !task.isDone);
  }

  // Removes a task, animates its row away, and offers Undo.
  void _deleteTask(Task task) {
    final index = _tasks.indexOf(task); // remember where it was, for Undo
    setState(() => _tasks.removeAt(index));

    // The list needs a copy of the row to animate it away.
    // IgnorePointer: the row is on its way out, so ignore taps on it.
    _listKey.currentState!.removeItem(
      index,
      (context, animation) =>
          IgnorePointer(child: _buildRow(task, animation)),
    );

    // Show a message with an Undo button that puts the task back
    // in the same place. hideCurrentSnackBar removes any older message first.
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Deleted "${task.title}"'),
          action: SnackBarAction(
            label: 'Undo',
            // clamp keeps the position valid even if the list got shorter.
            onPressed: () => _insertTask(index.clamp(0, _tasks.length), task),
          ),
        ),
      );
  }

  // Builds one row. The animation makes the row grow in when it is added
  // and shrink away when it is deleted.
  Widget _buildRow(Task task, Animation<double> animation) {
    // SizeTransition animates the row's height between 0 and full.
    return SizeTransition(
      sizeFactor: animation,
      // ListTile is one row: checkbox, title, description, delete icon.
      child: ListTile(
        // Tapping the row (not the checkbox or icon) opens the edit screen.
        onTap: () => _openEditScreen(task),
        // The checkbox on the left; tapping it ticks the task.
        leading: Checkbox(
          value: task.isDone,
          onChanged: (_) => _toggleTask(task),
        ),
        // AnimatedDefaultTextStyle smoothly fades the title to grey
        // and crosses it out when the task is done (and back again).
        title: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: task.isDone ? Colors.grey : null,
                decoration: task.isDone
                    ? TextDecoration.lineThrough
                    : TextDecoration.none,
              ),
          child: Text(task.title),
        ),
        // A one-line preview of the description ("..." if longer).
        // null means "show no subtitle" when there is no description.
        subtitle: task.description.isEmpty
            ? null
            : Text(
                task.description,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
        // The trash icon on the right; tapping it deletes the task.
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          tooltip: 'Delete task',
          onPressed: () => _deleteTask(task),
        ),
      ),
    );
  }

  // Draws the screen from the current _tasks list.
  @override
  Widget build(BuildContext context) {
    // Is the app in dark mode right now? Picks the sun or moon icon.
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Scaffold gives the standard page layout: app bar, body, floating button.
    return Scaffold(
      // AppBar is the bar at the top with the title.
      appBar: AppBar(
        title: const Text('My Tasks'),
        // actions = buttons on the right side of the AppBar.
        actions: [
          // The theme button: a sun in dark mode, a moon in light mode.
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            tooltip: 'Switch light/dark theme',
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),

      // Stack puts widgets on top of each other: the "no tasks" hint
      // behind the list. The list always stays on screen, so that
      // _listKey can always reach it.
      body: Stack(
        children: [
          // The hint, only while the list is empty.
          if (_tasks.isEmpty)
            const Center(child: Text('No tasks yet. Tap + to add one.')),
          // AnimatedList works like ListView.builder, but it can
          // animate rows in and out (see _insertTask and _deleteTask).
          AnimatedList(
            key: _listKey,
            initialItemCount: _tasks.length,
            itemBuilder: (context, index, animation) =>
                _buildRow(_tasks[index], animation),
          ),
        ],
      ),

      // The round "+" button in the corner opens screen 2 in add mode.
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTaskScreen,
        tooltip: 'Add task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
