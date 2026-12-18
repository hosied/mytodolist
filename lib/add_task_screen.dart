import 'package:flutter/material.dart';

import 'task.dart';

// Screen 2, with two modes:
// - Add mode (opened with +): an empty form.
// - Edit mode (opened by tapping a task): the same form, filled in with
//   that task, so you can read its description and change it.
// It is Stateful because it owns TextEditingControllers,
// which must be created once and cleaned up when the screen closes.
class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key, this.task});

  // The route name used with Navigator.pushNamed (see main.dart).
  static const routeName = '/task';

  // The task to edit. null means "add mode": there is no task yet.
  final Task? task;

  // Creates the State object that holds the controllers.
  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

// The State object: keeps the controllers alive while the screen is open.
class _AddTaskScreenState extends State<AddTaskScreen> {
  // One controller per text box. "late" means "I'll set this in initState",
  // because up here we can't read widget.task yet.
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  // A getter: true when Screen 1 passed in a task (edit mode).
  bool get _isEditing => widget.task != null;

  // Runs once when the screen opens: fills the boxes with the task's text
  // in edit mode. In add mode widget.task is null, so ?. gives null
  // and the boxes start empty.
  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title);
    _descriptionController =
        TextEditingController(text: widget.task?.description);
  }

  // Called when the screen is closed: frees the controllers' memory.
  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // Checks the title, then sends the task's text back to the Home screen.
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

    // Close this screen and hand the text back to whoever opened it.
    // In edit mode, Screen 1 copies this into the existing task.
    Navigator.pop(
      context,
      Task(title, _descriptionController.text.trim()),
    );
  }

  // Draws the form. The same form is used for both modes;
  // only the titles and button text change.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar's title depends on the mode; its back arrow returns to the list.
      appBar: AppBar(title: Text(_isEditing ? 'Edit Task' : 'Add Task')),
      // Padding adds empty space around the edges so nothing touches them.
      body: Padding(
        padding: const EdgeInsets.all(16),
        // Column stacks the two text boxes and the button vertically.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The title box. The keyboard opens right away only in add mode,
            // so in edit mode you can read first.
            // (The box border comes from the theme in main.dart.)
            TextField(
              controller: _titleController,
              autofocus: !_isEditing,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 16), // empty space
            // The description box: 4 lines tall, for longer text.
            TextField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'Add more details about this task...',
              ),
            ),
            const SizedBox(height: 24), // empty space
            // The Save button; its text depends on the mode.
            ElevatedButton(
              onPressed: _save,
              child: Text(_isEditing ? 'Save Changes' : 'Save'),
            ),
          ],
        ),
      ),
    );
  }
}
