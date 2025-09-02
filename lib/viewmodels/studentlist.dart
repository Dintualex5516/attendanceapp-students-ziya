
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:students_attendance_app/data/student_repo.dart';
import '../models/student.dart';


class StudentListViewModel extends ChangeNotifier {
  final StudentRepository repo;
  List<Student> _students = [];

  List<Student> get students => List.unmodifiable(_students);

  StudentListViewModel({required this.repo});

  void load() {
    _students = repo.getStudents();
    notifyListeners();
  }

  Future<void> addStudent({
    required String name,
    required String rollNumber,
    required String className,
  }) async {
    final id = _generateId();
    final newStudent = Student(
      id: id,
      name: name,
      rollNumber: rollNumber,
      className: className,
    );
    _students = await repo.addStudent(newStudent);
    notifyListeners();
  }

  Future<void> updateStudent(Student updated) async {
    _students = await repo.updateStudent(updated);
    notifyListeners();
  }

  String _generateId() => DateTime.now().millisecondsSinceEpoch.toString() + Random().nextInt(9999).toString();
}
