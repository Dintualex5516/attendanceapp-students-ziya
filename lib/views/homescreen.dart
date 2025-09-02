import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:students_attendance_app/utils/dateutils.dart';
import 'package:students_attendance_app/viewmodels/attendancevm.dart';
import 'package:students_attendance_app/viewmodels/studentlist.dart';
import 'package:students_attendance_app/views/add_studentscreen.dart';
import 'package:students_attendance_app/views/reportscreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final String todayKey;

  @override
  void initState() {
    super.initState();
    todayKey = DateTime.now().yMd;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StudentListViewModel>().load();
      context.read<AttendanceViewModel>().refreshFromRepo();
    });
  }

  @override
  Widget build(BuildContext context) {
    final students = context.watch<StudentListViewModel>().students;
    final attendanceVm = context.watch<AttendanceViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance Today'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'Report',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ReportScreen()),
            ),
          ),
        ],
      ),
      body: students.isEmpty
          ? const Center(child: Text('No students yet. Tap + to add.'))
          : ListView.separated(
              itemCount: students.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, idx) {
                final s = students[idx];
                final present = attendanceVm.isPresent(s.id, todayKey);
                return ListTile(
                  title: Text(s.name),
                  subtitle: Text('Roll: ${s.rollNumber} • Class: ${s.className}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('Absent'),
                      Switch(
  value: present,
  onChanged: (val) async {
    await attendanceVm.setAttendance(
      studentId: s.id,
      date: todayKey,
      present: val,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Marked ${s.name} as ${val ? 'Present' : 'Absent'}',
        ),
      ),
    );
  },

  activeTrackColor: Colors.green,
  inactiveTrackColor: Colors.red,

),

                      const Text('Present'),
                    ],
                  ),
                );
              },
            ),
    floatingActionButton: FloatingActionButton.extended(
  onPressed: () async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddStudentScreen()),
    );
    if (!mounted) return;
    context.read<StudentListViewModel>().load();
    context.read<AttendanceViewModel>().refreshFromRepo();
  },
  backgroundColor: Colors.blue,          
  foregroundColor: Colors.white,        
  icon: const Icon(Icons.person_add),   
  label: const Text('Add Student'),     
),

    );
  }
}
