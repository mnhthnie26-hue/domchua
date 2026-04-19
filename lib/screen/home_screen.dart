import 'package:flutter/material.dart';
import '../models/room_model.dart';
import '../services/user_service.dart';
import 'detail_screen.dart';

const Color bookingBlue = Color(0xFF003580);
const Color bookingYellow = Color(0xFFfebb02);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Room> _filteredRooms = [];

  @override
  void initState() {
    super.initState();
    _filteredRooms = Room.dummyData; 
  }

  void _runFilter(String enteredKeyword) {
    setState(() {
      _filteredRooms = Room.dummyData.where((room) =>
          room.title.toLowerCase().contains(enteredKeyword.toLowerCase()) ||
          room.address.toLowerCase().contains(enteredKeyword.toLowerCase())).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(height: 100, width: double.infinity, color: bookingBlue),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 10, 15, 0),
                child: Container(
                  decoration: BoxDecoration(color: bookingYellow, borderRadius: BorderRadius.circular(8), border: Border.all(color: bookingYellow, width: 3)),
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4)),
                    child: TextField(
                      onChanged: (value) => _runFilter(value),
                      decoration: const InputDecoration(hintText: "Tìm kiếm vị trí...", prefixIcon: Icon(Icons.search, color: Colors.grey), border: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 15)),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text("Kết quả tìm kiếm", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[900])),
          ),
          ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true, 
            itemCount: _filteredRooms.length,
            itemBuilder: (context, index) {
              final room = _filteredRooms[index];
              bool isSaved = UserService.savedRooms.contains(room);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                elevation: 2,
                child: InkWell(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(room: room))).then((_) => setState((){})),
                  child: Row(
                    children: [
                      Container(width: 100, height: 130, color: Colors.blue[50], child: const Icon(Icons.image, color: bookingBlue)),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(room.title, style: const TextStyle(fontWeight: FontWeight.bold, color: bookingBlue), maxLines: 2),
                              const SizedBox(height: 5),
                              Text(room.address, style: const TextStyle(fontSize: 12, color: Colors.blue, decoration: TextDecoration.underline)),
                              const SizedBox(height: 15),
                              Align(
                                alignment: Alignment.bottomRight,
                                child: Text("VND ${room.price.toInt()}", style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                              )
                            ],
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border, color: isSaved ? Colors.red : Colors.grey),
                        onPressed: () => setState(() => UserService.toggleSaveRoom(room)),
                      )
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}