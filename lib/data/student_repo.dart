import 'package:students_attendance_app/service/storageservice.dart';


import '../../models/student.dart';

class StudentRepository {
  final LocalStorageService _storage;

  StudentRepository(this._storage);

  List<Student> getStudents() {
    return _storage.getStudents();
  }

  Future<List<Student>> addStudent(Student student) async {
    final list = getStudents();
    list.add(student);
    await _storage.saveStudents(list);
    return list;
  }

  Future<List<Student>> updateStudent(Student updated) async {
    final list = getStudents();
    final idx = list.indexWhere((s) => s.id == updated.id);
    if (idx != -1) {
      list[idx] = updated;
      await _storage.saveStudents(list);
    }
    return list;
  }

  Future<List<Student>> saveAll(List<Student> students) async {
    await _storage.saveStudents(students);
    return students;
  }
}
