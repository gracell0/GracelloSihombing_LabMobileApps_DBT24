import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import 'chatbox.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen> {
  final List<ChatConversation> _conversations = _generateConversations();

  static List<ChatConversation> _generateConversations() {
    final now = DateTime.now();
    return [
      ChatConversation(id: '1', userName: 'User 2', userAvatar: 'assets/kai cenat.jpg', lastMessage: 'Good Morning! are you taking any offer for...', lastTime: now.subtract(const Duration(minutes: 5)), isOnline: true, messages: []),
      ChatConversation(id: '2', userName: 'Buyer 1', userAvatar: '', lastMessage: 'Would you mind if I pay it on the spot?', lastTime: now.subtract(const Duration(minutes: 20)), messages: []),
      ChatConversation(id: '3', userName: 'Buyer 2', userAvatar: '', lastMessage: 'Im sorry, but the shipping process could ta...', lastTime: now.subtract(const Duration(hours: 1)), messages: []),
      ChatConversation(id: '4', userName: 'Seller 2', userAvatar: '', lastMessage: 'Thank You!!!', lastTime: now.subtract(const Duration(hours: 2)), messages: []),
      ChatConversation(id: '5', userName: 'Seller 3', userAvatar: '', lastMessage: 'Do you have it on green?', lastTime: now.subtract(const Duration(hours: 3)), messages: []),
      ChatConversation(id: '6', userName: 'Buyer 3', userAvatar: '', lastMessage: 'I like this one.', lastTime: now.subtract(const Duration(hours: 5)), messages: []),
      ChatConversation(id: '7', userName: 'Seller 4', userAvatar: '', lastMessage: 'I prefer if you raise your offer', lastTime: now.subtract(const Duration(hours: 8)), messages: []),
      ChatConversation(id: '8', userName: 'Buyer 4', userAvatar: '', lastMessage: 'Is this still available?', lastTime: now.subtract(const Duration(days: 1)), messages: []),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFB8DFC8), width: 1.5),
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF5BA07A), size: 14),
              onPressed: () => Navigator.pop(context),
              padding: EdgeInsets.zero,
            ),
          ),
        ),
        title: const Text(
          'Messages',
          style: TextStyle(color: Color(0xFF4E6645), fontSize: 18, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Container(
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFE7F6E2),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFB8DFC8), width: 1),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search direct messages',
                  hintStyle: TextStyle(color: Color(0xFF8CB9A3), fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: Color(0xFF8CB9A3), size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 11),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: ListView.builder(
              itemCount: _conversations.length,
              itemBuilder: (context, index) {
                final conv = _conversations[index];
                return _ConversationTile(
                  conversation: conv,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => ChatBoxScreen(conversation: conv)));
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

class _ConversationTile extends StatelessWidget {
  final ChatConversation conversation;
  final VoidCallback onTap;

  const _ConversationTile({required this.conversation, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: const Color(0xFFE7F6E2),
                      backgroundImage: conversation.userAvatar.startsWith('assets/')
                          ? AssetImage(conversation.userAvatar) as ImageProvider
                          : conversation.userAvatar.isNotEmpty
                              ? NetworkImage(conversation.userAvatar)
                              : null,
                      child: conversation.userAvatar.isEmpty
                          ? const Icon(Icons.person, color: Color(0xFF4E6645), size: 30)
                          : null,
                    ),
                    if (conversation.isOnline)
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 13,
                          height: 13,
                          decoration: BoxDecoration(
                            color: const Color(0xFF4CAF50),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(conversation.userName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: Color(0xFF4E6645))),
                      const SizedBox(height: 3),
                      Text(conversation.lastMessage, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF8CB9A3), fontSize: 13)),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.notifications_none, size: 22, color: Color(0xFF4E6645)),
              ],
            ),
          ),
        ),
        const Divider(height: 1, color: Color(0xFFE8F5EE), indent: 16, endIndent: 16),
      ],
    );
  }
}