

import 'package:flutter/foundation.dart';
import 'package:students_attendance_app/data/student_repo.dart';
import '../models/student.dart';


class AttendanceViewModel extends ChangeNotifier {
  final StudentRepository repo;
  List<Student> _students = [];

  AttendanceViewModel({required this.repo}) {
    _students = repo.getStudents();
  }

  List<Student> get students => List.unmodifiable(_students);

  void refreshFromRepo() {
    _students = repo.getStudents();
    notifyListeners();
  }

  bool isPresent(String studentId, String date) {
    final student = _students.firstWhere(
      (s) => s.id == studentId,
      orElse: () => Student(id: '', name: '', rollNumber: '', className: ''),
    );
    if (student.id.isEmpty) return false;
    return student.attendance[date] ?? false;
  }

  Future<void> setAttendance({
    required String studentId,
    required String date,
    required bool present,
  }) async {
    final list = repo.getStudents();
    final index = list.indexWhere((s) => s.id == studentId);
    if (index == -1) return;
    final updated = list[index].copyWith(
      attendance: {
        ...list[index].attendance,
        date: present,
      },
    );
    list[index] = updated;
    await repo.saveAll(list);
    _students = list;
    notifyListeners();
  }
}
