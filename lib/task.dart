// A tiny class that holds one task: its title, description and whether it is done.
class Task {
  Task(this.title, this.description);

  String title; // the short text shown in the list; can be edited
  String description; // the longer details; may be empty; can be edited
  bool isDone = false; // changes when the checkbox is tapped
}
