class ChatMessage {
  final String id;
  final String text;
  final bool isMe;
  final DateTime timestamp;
  final String? imageUrl;
  final ChatProduct? product;

  ChatMessage({
    required this.id,
    required this.text,
    required this.isMe,
    required this.timestamp,
    this.imageUrl,
    this.product,
  });
}

class ChatProduct {
  final String name;
  final String imageUrl;
  final double price;

  ChatProduct({
    required this.name,
    required this.imageUrl,
    required this.price,
  });
}

class ChatConversation {
  final String id;
  final String userName;
  final String userAvatar;
  final String lastMessage;
  final DateTime lastTime;
  final bool isOnline;
  final List<ChatMessage> messages;

  ChatConversation({
    required this.id,
    required this.userName,
    required this.userAvatar,
    required this.lastMessage,
    required this.lastTime,
    this.isOnline = false,
    required this.messages,
  });
}