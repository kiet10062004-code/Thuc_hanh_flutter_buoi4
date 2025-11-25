import 'package:flutter/material.dart';

class ScheduleScreen extends StatelessWidget {
  final List<Map<String, String>> schedule = [
    {'day': 'Thứ 2', 'subject': 'Toán', 'time': '08:00 - 09:30'},
    {'day': 'Thứ 3', 'subject': 'Văn', 'time': '09:40 - 11:10'},
    {'day': 'Thứ 4', 'subject': 'Anh', 'time': '08:00 - 09:30'},
    {'day': 'Thứ 5', 'subject': 'Lý', 'time': '10:00 - 11:30'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: schedule.length,
      itemBuilder: (context, index) {
        final item = schedule[index];
        return Card(
          margin: EdgeInsets.all(8),
          child: ListTile(
            title: Text(item['subject']!),
            subtitle: Text('${item['day']} - ${item['time']}'),
          ),
        );
      },
    );
  }
}
