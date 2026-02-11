import 'package:flutter/material.dart';
import 'components/contact_card.dart';
import 'models/contact.dart';
import 'pages/chat.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chat App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const ContactsListPage(),
    );
  }
}

class ContactsListPage extends StatelessWidget {
  const ContactsListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Sample contacts data
    final List<Contact> contacts = [
      Contact(
        name: "Ayam 1",
        message: "Ok, let me check",
        time: "9:42am",
        avatarUrl: "https://png.pngtree.com/png-clipart/20250118/original/pngtree-expressive-chicken-illustration-bright-red-comb-and-wattles-png-image_20266506.png",
        isOnline: true,
      ),
      Contact(
        name: "Ayam 2",
        message: "See you tomorrow",
        time: "Yesterday",
        avatarUrl: "https://png.pngtree.com/png-clipart/20250118/original/pngtree-expressive-chicken-illustration-bright-red-comb-and-wattles-png-image_20266506.png",
        isOnline: false,
      ),
      Contact(
        name: "Ayam 3",
        message: "Ok",
        time: "Monday",
        avatarUrl: "https://png.pngtree.com/png-clipart/20250118/original/pngtree-expressive-chicken-illustration-bright-red-comb-and-wattles-png-image_20266506.png",
        isOnline: true,
      ),
      Contact(
        name: "Ayam 4",
        message: "Check the documents",
        time: "Monday",
        avatarUrl: "https://png.pngtree.com/png-clipart/20250118/original/pngtree-expressive-chicken-illustration-bright-red-comb-and-wattles-png-image_20266506.png",
        isOnline: false,
      ),
      Contact(
        name: "Ayam 5",
        message: "Good morning",
        time: "Tuesday",
        avatarUrl: "https://png.pngtree.com/png-clipart/20250118/original/pngtree-expressive-chicken-illustration-bright-red-comb-and-wattles-png-image_20266506.png",
        isOnline: true,
      ),
      Contact(
        name: "Ayam 6",
        message: "Thank you",
        time: "Sunday",
        avatarUrl: "https://png.pngtree.com/png-clipart/20250118/original/pngtree-expressive-chicken-illustration-bright-red-comb-and-wattles-png-image_20266506.png",
        isOnline: false,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          "Messages",
          style: TextStyle(
            color: Colors.black87,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          //banner
          Container(
            margin: const EdgeInsets.all(16.0),
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFB8A4E8), Color(0xFFD4C4F5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundImage: NetworkImage(contacts[0].avatarUrl),
                  backgroundColor: Colors.white,
                ),
                const SizedBox(width: 16),
                const Text(
                  "Selamat Pagi, Gracello",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          // Contacts list
          Expanded(
            child: ListView.builder(
              itemCount: contacts.length,
              itemBuilder: (context, index) {
                return ContactCard(
                  contact: contacts[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatPage(
                          contact: contacts[index],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}