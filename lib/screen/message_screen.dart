import 'package:flutter/material.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _buildMessageItem("Chủ trọ Tây Thạnh", "Dạ phòng gác lửng giá 3tr5 vẫn còn.", "10:30", true),
        _buildMessageItem("Cô Lan (Phú Thọ Hòa)", "Cọc 1 tháng em nhé.", "Hôm qua", false),
      ],
    );
  }

  Widget _buildMessageItem(String name, String message, String time, bool isUnread) {
    return ListTile(
      leading: const CircleAvatar(backgroundColor: Colors.blue, child: Icon(Icons.person, color: Colors.white)),
      title: Text(name, style: TextStyle(fontWeight: isUnread ? FontWeight.bold : FontWeight.normal)),
      subtitle: Text(message, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Text(time, style: TextStyle(color: isUnread ? Colors.blue : Colors.grey, fontSize: 12)),
    );
  }
}