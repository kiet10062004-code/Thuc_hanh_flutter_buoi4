import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'schedule_screen.dart';
import 'grades_screen.dart';
import 'grades_for_parent_screen.dart';
import 'grades_for_admin_screen.dart'; // màn admin riêng

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  late List<Widget> _screens;
  late List<BottomNavigationBarItem> _items;

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthProvider>();

    // PHÂN QUYỀN MÀN HÌNH & NAVIGATION
    if (auth.role == UserRole.parent) {
      // Phụ huynh chỉ xem điểm học sinh, không dùng BottomNavigationBar
      return Scaffold(
        appBar: AppBar(
          title: Text("Điểm học sinh"),
          actions: [
            IconButton(
              icon: Icon(Icons.logout),
              onPressed: () => auth.logout(),
            ),
          ],
        ),
        body: GradesForParentScreen(),
      );
    }

    // Student và Admin dùng BottomNavigationBar
    if (auth.role == UserRole.student) {
      _screens = [ScheduleScreen(), GradesScreen()];
      _items = [
        BottomNavigationBarItem(icon: Icon(Icons.schedule), label: "Lịch học"),
        BottomNavigationBarItem(icon: Icon(Icons.grade), label: "Điểm số"),
      ];
    } else if (auth.role == UserRole.admin) {
      _screens = [ScheduleScreen(), GradesForAdminScreen()]; // màn admin riêng
      _items = [
        BottomNavigationBarItem(icon: Icon(Icons.schedule), label: "Lịch học"),
        BottomNavigationBarItem(icon: Icon(Icons.manage_accounts), label: "Quản lý điểm"),
      ];
    } else {
      // fallback, tránh lỗi BottomNavigationBar
      _screens = [ScheduleScreen(), ScheduleScreen()]; 
      _items = [
        BottomNavigationBarItem(icon: Icon(Icons.schedule), label: "Lịch học"),
        BottomNavigationBarItem(icon: Icon(Icons.info), label: "Info"),
      ];
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Home - ${auth.role.toString().split('.').last}"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => auth.logout(),
          ),
        ],
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: _items,
      ),
    );
  }
}
