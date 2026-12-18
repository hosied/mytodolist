// A tiny class that holds one task: its title, description and whether it is done.
class Task {
  Task(this.title, this.description);

  final String title; // the short text shown in the list; never changes
  final String description; // the longer details; may be empty
  bool isDone = false; // changes when the checkbox is tapped
}
