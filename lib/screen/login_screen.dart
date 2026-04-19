import 'package:flutter/material.dart';
import '../layout/main_layout.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home_work_rounded, size: 100, color: Color(0xFF003580)),
            const SizedBox(height: 10),
            const Text("TÂN PHÚ ROOM", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF003580))),
            const SizedBox(height: 40),
            const TextField(decoration: InputDecoration(labelText: "Email", border: OutlineInputBorder(), prefixIcon: Icon(Icons.email))),
            const SizedBox(height: 15),
            const TextField(obscureText: true, decoration: InputDecoration(labelText: "Mật khẩu", border: OutlineInputBorder(), prefixIcon: Icon(Icons.lock))),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF003580)),
                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainLayout())),
                child: const Text("ĐĂNG NHẬP", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}