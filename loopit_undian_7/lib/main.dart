import 'package:flutter/material.dart';
import 'chat/chatlist.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7DC9A0)),
        useMaterial3: true,
      ),
      home: const ChatListScreen(),
    );
  }
}
