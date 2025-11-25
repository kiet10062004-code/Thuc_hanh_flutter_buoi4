import 'package:flutter/material.dart';

class GradesForParentScreen extends StatelessWidget {
  // Dữ liệu local giả lập điểm học sinh
  final List<Map<String, dynamic>> studentGrades = [
    {'subject': 'Toán', 'grade': 8.5},
    {'subject': 'Văn', 'grade': 9.0},
    {'subject': 'Anh', 'grade': 7.5},
    {'subject': 'Lý', 'grade': 8.0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Điểm số học sinh")),
      body: ListView.builder(
        itemCount: studentGrades.length,
        itemBuilder: (context, index) {
          final item = studentGrades[index];
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              title: Text(item['subject']),
              trailing: Text(item['grade'].toString()),
            ),
          );
        },
      ),
    );
  }
}
