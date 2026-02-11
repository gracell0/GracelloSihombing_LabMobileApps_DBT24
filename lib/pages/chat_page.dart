import 'package:flutter/material.dart';
import 'chat_detail_page.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> chats = [
      {
        'name': 'Jose',
        'message': 'bodow',
        'time': '2h',
        'active': 'false',
        'profileUrl': 'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
      },
      {
        'name': 'Peter',
        'message': 'ong bruh',
        'time': '5h',
        'active': 'false',
        'profileUrl': 'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
      },
      {
        'name': 'Diypta',
        'message': 'yoi boy',
        'time': '1d',
        'active': 'true',
        'profileUrl': 'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
      },
      {
        'name': 'Joseph',
        'message': 'login',
        'time': '',
        'active': 'true',
        'profileUrl': 'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
      },
      {
        'name': 'Nael',
        'message': 'Sent a reel',
        'time': '3d',
        'active': 'false',
        'profileUrl': 'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
      },
      {
        'name': 'Calvin',
        'message': 'Sent a photo',
        'time': '1w',
        'active': 'false',
        'profileUrl': 'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Text(
              'Buttermilk',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Icon(Icons.keyboard_arrow_down),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_square),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search or ask Meta AI',
                hintStyle: TextStyle(color: Colors.grey[600]),
                prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                filled: true,
                fillColor: const Color(0xFF262626),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          
          // Messages Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text(
                      'Messages',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(Icons.notifications_off, size: 16, color: Colors.grey[600]),
                  ],
                ),
                const Text(
                  'Requests',
                  style: TextStyle(
                    color: Color(0xFF0095F6),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          
          // Chat List
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                final isActive = chat['active'] == 'true';
                
                return ListTile(
                  leading: Stack(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage(chat['profileUrl']!),
                        backgroundColor: Colors.grey[800],
                        onBackgroundImageError: (error, stackTrace) {},
                      ),
                      if (isActive)
                        const Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 7,
                            backgroundColor: Colors.green,
                            child: CircleAvatar(
                              radius: 5,
                              backgroundColor: Colors.green,
                            ),
                          ),
                        ),
                    ],
                  ),
                  title: Text(
                    chat['name']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    chat['message']!,
                    style: TextStyle(
                      color: chat['message']! == 'Active now'
                          ? const Color(0xFF0095F6)
                          : Colors.grey,
                      fontWeight: chat['message']! == 'Active now'
                          ? FontWeight.w500
                          : FontWeight.normal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (chat['time']!.isNotEmpty)
                        Text(
                          chat['time']!,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      const SizedBox(height: 4),
                      const Icon(Icons.camera_alt_outlined, color: Colors.grey),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatDetailPage(
                          name: chat['name']!,
                          profileUrl: chat['profileUrl']!,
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