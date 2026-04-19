import 'package:flutter/material.dart';
import 'screen/login_screen.dart';
import 'services/user_service.dart'; // Thêm dòng này

void main() async {
  // Dòng này bắt buộc phải có khi chạy code async trước khi runApp
  WidgetsFlutterBinding.ensureInitialized();
  
  // Tải dữ liệu từ SQLite vào UserService trước khi dựng UI
  await UserService.loadDataFromDatabase();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tân Phú Room',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}