import 'package:flutter/material.dart';

class GradesScreen extends StatelessWidget {
  final List<Map<String, dynamic>> myGrades = [
    {'subject': 'Toán', 'grade': 9.0},
    {'subject': 'Văn', 'grade': 8.0},
    {'subject': 'Anh', 'grade': 7.5},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Điểm số của bạn")),
      body: ListView.builder(
        itemCount: myGrades.length,
        itemBuilder: (context, index) {
          final item = myGrades[index];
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
