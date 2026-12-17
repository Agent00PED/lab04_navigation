// lib/models/task.dart
// Plain Dart model: no Flutter import, no UI.
class Task {
  Task(this.title, {this.done = false});

  final String title;
  bool done; // not final: Home sets it to true when Detail pops true

  String get status => done ? 'Done' : 'Open';
}
