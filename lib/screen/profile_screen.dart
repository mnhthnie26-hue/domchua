import 'package:flutter/material.dart';
import '../services/user_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 30),
          const CircleAvatar(radius: 50, backgroundColor: Colors.blue, child: Icon(Icons.person, size: 50, color: Colors.white)),
          const SizedBox(height: 10),
          const Text("Sinh Viên Tân Phú", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const Text("sinhvien@huit.edu.vn", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 20),
          const Divider(height: 1),
          ListTile(leading: const Icon(Icons.favorite, color: Colors.red), title: const Text("Phòng đã lưu"), trailing: Text("${UserService.savedRooms.length}")),
          const Divider(height: 1),
          ListTile(leading: const Icon(Icons.history, color: Colors.blue), title: const Text("Lịch sử xem"), trailing: Text("${UserService.historyRooms.length}")),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.grey),
            title: const Text("Đăng xuất"),
            onTap: () {
              UserService.savedRooms.clear();
              UserService.historyRooms.clear();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
    );
  }
}