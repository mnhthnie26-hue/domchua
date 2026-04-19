import 'package:flutter/material.dart';
import '../services/user_service.dart';
import 'detail_screen.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  Widget build(BuildContext context) {
    final savedRooms = UserService.savedRooms;

    if (savedRooms.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            const Text("Bạn chưa lưu phòng nào", style: TextStyle(fontSize: 18, color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 10, bottom: 20),
      itemCount: savedRooms.length,
      itemBuilder: (context, index) {
        final room = savedRooms[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          elevation: 2,
          child: ListTile(
            leading: const Icon(Icons.home, color: Color(0xFF003580), size: 40),
            title: Text(room.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF003580))),
            subtitle: Text("VND ${room.price.toInt()}", style: const TextStyle(fontWeight: FontWeight.bold)),
            trailing: IconButton(
              icon: const Icon(Icons.favorite, color: Colors.red),
              onPressed: () => setState(() => UserService.toggleSaveRoom(room)),
            ),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(room: room))).then((_) => setState((){})),
          ),
        );
      },
    );
  }
}