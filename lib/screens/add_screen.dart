import 'package:flutter/material.dart';
import '../models/task.dart';

/// S2: พิมพ์ชื่องาน → Enter → ส่งงานใหม่กลับ Home
/// หน้านี้ไม่แก้ลิสต์เอง แค่ส่งงานกลับไป
class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    // ปุ่มย้อนกลับ = ปิดหน้าโดยไม่ส่งอะไร (null)
    appBar: AppBar(title: const Text('Add · 67111427')),
    body: TextField(
      autofocus: true,
      decoration: const InputDecoration(
        labelText: 'Task title',
        contentPadding: EdgeInsets.all(16),
      ),
      onSubmitted: (text) {
        final t = text.trim();
        if (t.isEmpty) return; // ไม่ได้พิมพ์ → อยู่หน้าเดิม
        Navigator.pop(context, Task(t)); // S2: ปิดหน้า ส่งงานใหม่กลับ
      },
    ),
  );
}
