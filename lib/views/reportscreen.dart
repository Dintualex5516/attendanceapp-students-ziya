import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:students_attendance_app/utils/dateutils.dart';
import 'package:students_attendance_app/viewmodels/reportvm.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.read<ReportViewModel>().refresh());
  }



Future<void> _chooseDate() async {
  final picked = await showDatePicker(
    context: context,
    initialDate: _selectedDate,
    firstDate: DateTime(2000),
    lastDate: DateTime.now().add(const Duration(days: 365)),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          datePickerTheme: DatePickerThemeData(
            surfaceTintColor: Colors.transparent, 
            dayBackgroundColor: MaterialStateProperty.resolveWith<Color?>(
              (states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.green; 
                }
                return null; 
              },
            ),
            dayForegroundColor: MaterialStateProperty.resolveWith<Color?>(
              (states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.white; 
                }
                return null;
              },
            ),
            todayBackgroundColor: MaterialStateProperty.resolveWith<Color?>(
              (states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.green; // Make “today” selected color consistent too
                }
                return null;
              },
            ),
            todayForegroundColor: MaterialStateProperty.resolveWith<Color?>(
              (states) {
                if (states.contains(MaterialState.selected)) {
                  return Colors.white;
                }
                return null;
              },
            ),
          ),
        ),
        child: child!,
      );
    },
  );

  if (picked != null) {
    setState(() {
      _selectedDate = picked;
    });
  }
}

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ReportViewModel>();
    final dateKey = _selectedDate.yMd;
    final summary = vm.summaryForDate(dateKey);
    final weeklyData = vm.weeklyPresentCounts(_selectedDate);

    return Scaffold(
      appBar: AppBar(title: const Text('Attendance Report')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                ElevatedButton.icon(
  onPressed: _chooseDate,
  icon: const Icon(Icons.calendar_today, color: Colors.white),
  label: Text(
    dateKey,
    style: const TextStyle(color: Colors.white),
  ),
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,      
    foregroundColor: Colors.white,      
  ),
),
                const SizedBox(width: 12),
              Container(
  color: Colors.green,  
  padding: const EdgeInsets.all(8.0),  
  child: Text(
    'Showing report for \n $dateKey',
    style: const TextStyle(color: Colors.white),  
    textAlign: TextAlign.center,
  ),
),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
  _StatCard(
    label: 'Total',
    count: summary['total']!,
    icon: Icons.group,
    iconColor: Colors.blue, 
  ),
  _StatCard(
    label: 'Present',
    count: summary['present']!,
    icon: Icons.check,
    iconColor: Colors.green, 
  ),
  _StatCard(
    label: 'Absent',
    count: summary['absent']!,
    icon: Icons.close,
    iconColor: Colors.red,
  ),
],

              
            ),
            const SizedBox(height: 24),
            const Text('Weekly Attendance (Present)', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Expanded(
              child: BarChart(
                BarChartData(
                  barGroups: weeklyData.asMap().entries.map((e) {
                    return BarChartGroupData(
                      x: e.key,
                      barRods: [BarChartRodData(toY: e.value.value.toDouble())],
                    );
                  }).toList(),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: true),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (val, meta) {
                          final idx = val.toInt();
                          if (idx < 0 || idx >= weeklyData.length) return const SizedBox();
                          return Text(
                            weeklyData[idx].key.substring(5),
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final int count;
  final IconData icon;
  final Color iconColor;

  const _StatCard({
    required this.label,
    required this.count,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
       Icon(icon, color: iconColor, size: 30),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 4),
        Text(count.toString(), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
