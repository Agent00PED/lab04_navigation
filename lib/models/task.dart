// lib/models/task.dart
// เก็บข้อมูลงานอย่างเดียว ไม่มีหน้าจอ
class Task {
  Task(this.title, {this.done = false});

  final String title;
  bool done; // ไม่ใส่ final เพราะ Home ต้องเปลี่ยนเป็น true ได้

  String get status => done ? 'Done' : 'Open';
}
