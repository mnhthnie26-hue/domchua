import 'package:flutter/material.dart';
import '../models/room_model.dart';
import '../services/user_service.dart';

class DetailScreen extends StatefulWidget {
  final Room room;
  const DetailScreen({super.key, required this.room});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    UserService.addToHistory(widget.room);
  }

  @override
  Widget build(BuildContext context) {
    bool isSaved = UserService.savedRooms.contains(widget.room);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết phòng", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF003580),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border, color: isSaved ? Colors.red : Colors.white),
            onPressed: () => setState(() => UserService.toggleSaveRoom(widget.room)),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(width: double.infinity, height: 200, color: Colors.blue[50], child: const Icon(Icons.apartment, size: 100, color: Colors.blue)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.room.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text("VND ${widget.room.price.toInt()}", style: const TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold)),
                  const Divider(height: 30),
                  Text(widget.room.description, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}