import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Thông báo", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF003580),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(10),
        children: const [
          ListTile(leading: Icon(Icons.local_offer, color: Colors.green), title: Text("Giảm giá phòng!", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("Phòng tại Vườn Lài vừa giảm xuống 4.5tr.")),
          ListTile(leading: Icon(Icons.check_circle, color: Colors.blue), title: Text("Xác nhận lịch xem", style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("Chủ trọ đã xác nhận lịch hẹn chiều nay.")),
        ],
      ),
    );
  }
}