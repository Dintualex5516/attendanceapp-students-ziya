

import 'package:flutter/foundation.dart';
import 'package:students_attendance_app/data/student_repo.dart';
import '../models/student.dart';


class ReportViewModel extends ChangeNotifier {
  final StudentRepository repo;
  List<Student> _students = [];

  ReportViewModel({required this.repo}) {
    _students = repo.getStudents();
  }

  void refresh() {
    _students = repo.getStudents();
    notifyListeners();
  }

  Map<String, int> summaryForDate(String date) {
    final total = _students.length;
    final presentCount = _students.where((s) => s.attendance[date] == true).length;
    final absentCount = total - presentCount;
    return {
      'total': total,
      'present': presentCount,
      'absent': absentCount,
    };
  }

  List<MapEntry<String, int>> weeklyPresentCounts(DateTime endDate) {
    final List<MapEntry<String, int>> counts = [];
    for (int i = 6; i >= 0; i--) {
      final day = DateTime(endDate.year, endDate.month, endDate.day).subtract(Duration(days: i));
      final dateKey = "${day.year.toString().padLeft(4, '0')}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}";
      final presentCount = _students.where((s) => s.attendance[dateKey] == true).length;
      counts.add(MapEntry(dateKey, presentCount));
    }
    return counts;
  }
}
