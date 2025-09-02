import 'package:hive_flutter/hive_flutter.dart';
import '../../models/student.dart';

class LocalStorageService {
  static const _studentsBoxName = 'students_box';
  static const _studentsKey = 'students_list';

  static final LocalStorageService _instance = LocalStorageService._internal();
  factory LocalStorageService() => _instance;
  LocalStorageService._internal();

  Box? _studentsBox;

  
  Future<void> init() async {
    await Hive.initFlutter();
    _studentsBox = await Hive.openBox(_studentsBoxName);
  }

  
  List<Student> getStudents() {
    final raw = (_studentsBox?.get(_studentsKey) as List?)?.cast<Map>() ?? [];
    return raw.map((e) => Student.fromJson(Map<String, dynamic>.from(e))).toList();
  }

  
  Future<void> saveStudents(List<Student> students) async {
    final list = students.map((s) => s.toJson()).toList();
    await _studentsBox?.put(_studentsKey, list);
  }
}
