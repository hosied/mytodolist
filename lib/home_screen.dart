import 'package:flutter/material.dart';

import 'add_task_screen.dart';
import 'task.dart';

// Screen 1: shows the list of tasks.
// It is Stateful because the list changes (add, tick, delete)
// and the screen must redraw when it does.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  // Creates the State object that holds this screen's changing data.
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// The State object keeps the data (the task list) alive between redraws.
class _HomeScreenState extends State<HomeScreen> {
  // All tasks live here, in memory only. They disappear when the app closes.
  final List<Task> _tasks = [];

  // Opens screen 2 in "add" mode and WAITS for it to close.
  // Whatever that screen passes to Navigator.pop() comes back here.
  Future<void> _openAddTaskScreen() async {
    final Task? newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );

    // newTask is null if the user pressed the back arrow without saving.
    if (newTask != null) {
      // setState tells Flutter "the data changed, please rebuild the screen".
      setState(() => _tasks.add(newTask));
    }
  }

  // Opens screen 2 in "details" mode for the tapped task.
  // Nothing comes back, because the details screen only shows the task.
  void _openDetails(Task task) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddTaskScreen(task: task)),
    );
  }

  // Flips a task between done and not done.
  void _toggleTask(Task task) {
    setState(() => task.isDone = !task.isDone);
  }

  // Removes a task from the list.
  void _deleteTask(Task task) {
    setState(() => _tasks.remove(task));
  }

  // Draws the screen from the current _tasks list.
  @override
  Widget build(BuildContext context) {
    // Scaffold gives the standard page layout: app bar, body, floating button.
    return Scaffold(
      // AppBar is the colored bar at the top with the title.
      appBar: AppBar(title: const Text('My Tasks')),

      // Show a hint when the list is empty, otherwise show the list.
      body: _tasks.isEmpty
          ? const Center(child: Text('No tasks yet. Tap + to add one.'))
          // ListView.builder only builds the rows that are on screen,
          // calling itemBuilder once per visible task.
          : ListView.builder(
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                final task = _tasks[index];

                // ListTile is one row: checkbox, title, description, delete icon.
                return ListTile(
                  // Tapping the row (not the checkbox or icon) opens the details.
                  onTap: () => _openDetails(task),
                  // The checkbox on the left; tapping it ticks the task.
                  leading: Checkbox(
                    value: task.isDone,
                    onChanged: (_) => _toggleTask(task),
                  ),
                  // The task's title, crossed out when it is done.
                  title: Text(
                    task.title,
                    style: TextStyle(
                      decoration:
                          task.isDone ? TextDecoration.lineThrough : null,
                    ),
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
                );
              },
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
