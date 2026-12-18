import 'package:flutter/material.dart';

import 'task.dart';

// Screen 2, with two modes:
// - Add mode (opened with +): a form with Title, Description and Save.
// - Details mode (opened by tapping a task): shows that task's details.
// It is Stateful because it owns TextEditingControllers,
// which must be created once and cleaned up when the screen closes.
class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key, this.task});

  // The task to show. null means "add mode": there is no task yet.
  final Task? task;

  // Creates the State object that holds the controllers.
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

// The State object: keeps the controllers alive while the screen is open.
class _AddTaskScreenState extends State<AddTaskScreen> {
  // One controller per text box, to read what the user typed.
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Called when the screen is closed: frees the controllers' memory.
  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // Checks the title, then sends the new task back to the Home screen.
  void _save() {
    // trim() removes spaces, so "   " also counts as empty.
    final title = _titleController.text.trim();

    if (title.isEmpty) {
      // A SnackBar is a short message at the bottom of the screen.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please type a title first.')),
      );
      return; // stop here: do not save a task without a title
    }

    // The description is optional, so it may be empty.
    final description = _descriptionController.text.trim();

    // Close this screen and hand the new task back to whoever opened it.
    Navigator.pop(context, Task(title, description));
  }

  // Picks which mode to draw: details if we were given a task, else the form.
  @override
  Widget build(BuildContext context) {
    // widget.task is the task Screen 1 passed in (or null).
    final task = widget.task;
    if (task != null) {
      return _buildDetails(task);
    }
    return _buildForm();
  }

  // Details mode: shows the task's title, status and full description.
  Widget _buildDetails(Task task) {
    return Scaffold(
      // The AppBar's back arrow returns to the list.
      appBar: AppBar(title: const Text('Task Details')),
      // Padding adds empty space around the edges so nothing touches them.
      body: Padding(
        padding: const EdgeInsets.all(16),
        // Column stacks the texts vertically, lined up on the left.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The title, in big text.
            Text(task.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8), // empty space
            // Whether the task is ticked on the list.
            Text(task.isDone ? 'Status: done' : 'Status: not done yet'),
            const SizedBox(height: 16), // empty space
            // The full description, or a hint if there is none.
            Text(
              task.description.isEmpty ? 'No description.' : task.description,
            ),
          ],
        ),
      ),
    );
  }

  // Add mode: the form with Title, Description and Save.
  Widget _buildForm() {
    return Scaffold(
      // The AppBar also shows a back arrow automatically.
      appBar: AppBar(title: const Text('Add Task')),
      // Padding adds empty space around the edges so nothing touches them.
      body: Padding(
        padding: const EdgeInsets.all(16),
        // Column stacks the two text boxes and the button vertically.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The title box. autofocus opens the keyboard right away.
            TextField(
              controller: _titleController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16), // empty space
            // The description box: 4 lines tall, for longer text.
            TextField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16), // empty space
            // The Save button.
            ElevatedButton(onPressed: _save, child: const Text('Save')),
          ],
        ),
      ),
    );
  }
}
