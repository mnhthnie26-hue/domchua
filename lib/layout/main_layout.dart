import 'package:flutter/material.dart';
import '../screen/home_screen.dart';
import '../screen/saved_screen.dart';
import '../screen/message_screen.dart';
import '../screen/profile_screen.dart';
import '../screen/notification_screen.dart';

const Color bookingBlue = Color(0xFF003580);

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;

  final List<String> _titles = ["Tân Phú Room", "Phòng đã lưu", "Tin nhắn", "Hồ sơ cá nhân"];

  final List<Widget> _pages = [
    const HomeScreen(),
    const SavedScreen(),
    const MessageScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: _selectedIndex == 0 
          ? const Row(
              children: [
                Text("Tân Phú ", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 22)),
                Text("Room", style: TextStyle(color: Colors.lightBlueAccent, fontWeight: FontWeight.w900, fontSize: 22)),
              ],
            )
          : Text(_titles[_selectedIndex], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: bookingBlue,
        elevation: 0,
        actions: [
          if (_selectedIndex == 0 || _selectedIndex == 1) // Chỉ hiện chuông ở Tab 1 và 2
            IconButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const NotificationScreen())), 
              icon: const Icon(Icons.notifications_none, color: Colors.white)
            ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: bookingBlue,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Đã lưu'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Tin nhắn'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Hồ sơ'),
        ],
      ),
    );
  }
}