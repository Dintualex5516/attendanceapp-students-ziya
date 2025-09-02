
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_attendance_app/data/student_repo.dart';
import 'package:students_attendance_app/service/storageservice.dart';
import 'package:students_attendance_app/viewmodels/attendancevm.dart';
import 'package:students_attendance_app/viewmodels/reportvm.dart';
import 'package:students_attendance_app/viewmodels/studentlist.dart';
import 'package:students_attendance_app/views/splashscreen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();


  final localStorage = LocalStorageService();
  await localStorage.init();


  final studentRepo = StudentRepository(localStorage);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => StudentListViewModel(repo: studentRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => AttendanceViewModel(repo: studentRepo),
        ),
        ChangeNotifierProvider(
          create: (_) => ReportViewModel(repo: studentRepo),
        ),
      ],
      child: const AttendanceApp(),
    ),
  );
}

class AttendanceApp extends StatelessWidget {
  const AttendanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Attendance Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
