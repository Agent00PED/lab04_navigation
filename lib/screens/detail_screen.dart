import 'package:flutter/material.dart';
import '../models/task.dart';

/// S3: รับงานมาตอนสร้างหน้า · กด Mark done → ส่ง true กลับ
class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // ดักตอนแอปถูกพับ (กดปุ่ม Home ของมือถือ)
  final _app = AppLifecycleListener(onPause: () => debugPrint('App: paused'));

  @override
  void initState() {
    super.initState();
    debugPrint('Detail: initState'); // ครั้งเดียว ตอนเปิดหน้า
  }

  @override
  void dispose() {
    _app.dispose();
    debugPrint('Detail: dispose'); // ครั้งเดียว ตอนปิดหน้า
    super.dispose();
  }

  void _done() => Navigator.pop(context, true); // S3: ปิดหน้า ส่ง true กลับ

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
