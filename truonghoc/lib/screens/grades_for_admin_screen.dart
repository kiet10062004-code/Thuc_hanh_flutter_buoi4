import 'package:flutter/material.dart';

class GradesForAdminScreen extends StatelessWidget {
  // Dữ liệu giả lập: danh sách học sinh và điểm
  final List<Map<String, dynamic>> students = [
    {'name': 'Nguyễn Văn A', 'Toán': 9.0, 'Văn': 8.5, 'Anh': 7.0},
    {'name': 'Trần Thị B', 'Toán': 8.0, 'Văn': 9.0, 'Anh': 8.5},
    {'name': 'Lê Văn C', 'Toán': 7.5, 'Văn': 8.0, 'Anh': 9.0},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Quản lý điểm - Admin")),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: [
            DataColumn(label: Text("Học sinh")),
            DataColumn(label: Text("Toán")),
            DataColumn(label: Text("Văn")),
            DataColumn(label: Text("Anh")),
          ],
          rows: students.map((student) {
            return DataRow(cells: [
              DataCell(Text(student['name'])),
              DataCell(Text(student['Toán'].toString())),
              DataCell(Text(student['Văn'].toString())),
              DataCell(Text(student['Anh'].toString())),
            ]);
          }).toList(),
        ),
      ),
    );
  }
}
