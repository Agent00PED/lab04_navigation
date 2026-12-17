import 'package:flutter/material.dart';
import '../models/task.dart';

/// S3: receives a Task through the constructor; "Mark done" pops true.
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // Fires when the whole app goes to the background (Home button).
  final _app = AppLifecycleListener(onPause: () => debugPrint('App: paused'));

  @override
  void initState() {
    super.initState();
    debugPrint('Detail: initState'); // once, when Detail is pushed
  }

  @override
  void dispose() {
    _app.dispose();
    debugPrint('Detail: dispose'); // once, when Detail is popped
    super.dispose();
  }

  void _done() => Navigator.pop(context, true); // S3: pop(true)

  @override
  Widget build(BuildContext context) {
    final t = widget.task;
    return Scaffold(
      appBar: AppBar(title: Text('${t.title} · 67111427')),
      body: Center(
        child: FilledButton(onPressed: _done, child: const Text('Mark done')),
      ),
    );
  }
}
