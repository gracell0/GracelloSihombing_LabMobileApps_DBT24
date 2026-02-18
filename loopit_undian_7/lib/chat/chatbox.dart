import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/chat_message.dart';

class ChatBoxScreen extends StatefulWidget {
  final ChatConversation conversation;
  const ChatBoxScreen({super.key, required this.conversation});

  @override
  State<ChatBoxScreen> createState() => _ChatBoxScreenState();
}

class _ChatBoxScreenState extends State<ChatBoxScreen> {
  final TextEditingController _controller = TextEditingController();
  final TextEditingController _priceController = TextEditingController(text: '0');
  final ScrollController _scrollController = ScrollController();
  late List<ChatMessage> _messages;
  bool _showProductCard = false;

  static const String _avatarAsset = 'assets/kai cenat.jpg';

  @override
  void initState() {
    super.initState();
    _messages = [
      ChatMessage(
        id: '1',
        text: '',
        isMe: false,
        timestamp: DateTime(2025, 1, 6, 10, 0),
        imageUrl: 'hoodie',
      ),
      ChatMessage(
        id: '2',
        text: "Good Morning! are you taking any offer for the jacket you're selling?",
        isMe: true,
        timestamp: DateTime(2025, 1, 6, 10, 5),
      ),
      ChatMessage(
        id: '3',
        text: "Sure, just say the number and i'll think about it.",
        isMe: false,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      ChatMessage(
        id: '4',
        text: '',
        isMe: true,
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
        imageUrl: 'product_card',
        product: ChatProduct(name: 'Jacket Cream color\nBrand ABC', imageUrl: 'assets/hoodie.png', price: 0),
      ),
    ];
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text,
        isMe: true,
        timestamp: DateTime.now(),
      ));
      _showProductCard = false;
    });
    _controller.clear();
    _scrollToBottom();
  }

  void _sendProductCard() {
    final price = double.tryParse(_priceController.text) ?? 0;
    setState(() {
      _messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: '',
        isMe: true,
        timestamp: DateTime.now(),
        imageUrl: 'product_card',
        product: ChatProduct(
          name: 'Jacket Cream color\nBrand ABC',
          imageUrl: 'assets/hoodie.png',
          price: price,
        ),
      ));
      _showProductCard = false;
      _priceController.text = '0';
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _dateLabel(DateTime dt) {
    final now = DateTime.now();
    if (dt.day == now.day && dt.month == now.month && dt.year == now.year) return 'Today';
    const months = ['January','February','March','April','May','June','July','August','September','October','November','December'];
    const days = ['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'];
    return '${days[dt.weekday - 1]}, ${dt.day} ${months[dt.month - 1]}';
  }

  bool _isDifferentDay(DateTime a, DateTime b) =>
      a.day != b.day || a.month != b.month || a.year != b.year;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE8F5EE), height: 1),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFB8DFC8), width: 1.5),
                color: Colors.white,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF5BA07A),
                size: 15,
              ),
            ),
          ),
        ),
        title: Column(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: const Color(0xFFDDF0E6),
              child: ClipOval(
                child: Image.asset(
                  _avatarAsset,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.person, color: Color(0xFF5BA07A), size: 28);
                  },
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              widget.conversation.userName,
              style: const TextStyle(
                color: Color(0xFF2E6B4F),
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        centerTitle: true,
        toolbarHeight: 75,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final showDate = index == 0 ||
                    _isDifferentDay(_messages[index - 1].timestamp, msg.timestamp);
                return Column(
                  children: [
                    if (showDate)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Text(
                          _dateLabel(msg.timestamp),
                          style: const TextStyle(color: Color(0xFF8CB9A3), fontSize: 12),
                        ),
                      ),
                    _buildMessageBubble(msg),
                  ],
                );
              },
            ),
          ),
          // Floating product card above input bar
          if (_showProductCard) _buildFloatingProductCard(),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage msg) {
    // Hoodie image
    if (msg.imageUrl == 'hoodie') {
      return Align(
        alignment: Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          width: 155,
          height: 145,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F0E8),
            borderRadius: BorderRadius.circular(14),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              'assets/hoodie.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const Center(
                child: Icon(Icons.checkroom, size: 60, color: Color(0xFFD4C5B0)),
              ),
            ),
          ),
        ),
      );
    }

    // Product card bubble
    if (msg.imageUrl == 'product_card') {
      final product = msg.product;
      final priceStr = product != null
          ? 'Rp ${product.price % 1 == 0 ? product.price.toInt() : product.price}'
          : 'Rp 0';
      return Align(
        alignment: Alignment.centerRight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 6),
              width: 210,
              decoration: BoxDecoration(
                color: const Color(0xFF9CBF8F),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      bottomLeft: Radius.circular(14),
                    ),
                    child: SizedBox(
                      width: 68,
                      height: 75,
                      child: Image.asset(
                        'assets/hoodie.png',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFFEDE8E0),
                          child: const Icon(Icons.checkroom, color: Color(0xFFD4C5B0), size: 32),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product?.name ?? 'Jacket Cream color\nBrand ABC',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Colors.white,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                priceStr,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF7DC9A0),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'Set',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.only(right: 4, bottom: 4),
              child: Icon(Icons.done_all, size: 14, color: Color(0xFF8CB9A3)),
            ),
          ],
        ),
      );
    }

    // Regular text bubble
    final isMe = msg.isMe;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.65),
            decoration: BoxDecoration(
              color: isMe ? const Color(0xFF9CBF8F) : const Color(0xFFE7F6E2),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft: Radius.circular(isMe ? 18 : 4),
                bottomRight: Radius.circular(isMe ? 4 : 18),
              ),
            ),
            child: Text(
              msg.text,
              style: TextStyle(color: isMe ? Colors.white : Colors.black87, fontSize: 14, height: 1.4),
            ),
          ),
          if (isMe)
            const Padding(
              padding: EdgeInsets.only(right: 4, bottom: 2),
              child: Icon(Icons.done_all, size: 14, color: Color(0xFF8CB9A3)),
            ),
        ],
      ),
    );
  }

  // Floating product card that appears above input bar when Bargain tapped
  Widget _buildFloatingProductCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF9CBF8F),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8, offset: const Offset(0, -2))],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(14),
              bottomLeft: Radius.circular(14),
            ),
            child: SizedBox(
              width: 70,
              height: 78,
              child: Image.asset(
                'assets/hoodie.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: const Color(0xFFEDE8E0),
                  child: const Icon(Icons.checkroom, color: Color(0xFFD4C5B0), size: 32),
                ),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jacket Cream color\nBrand ABC',
                    style: TextStyle(fontSize: 11, color: Colors.white, height: 1.35),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Text('Rp ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white)),
                      // Editable price field
                      SizedBox(
                        width: 70,
                        height: 28,
                        child: TextField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.white),
                          decoration: const InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(6)),
                              borderSide: BorderSide(color: Colors.white54, width: 1),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(6)),
                              borderSide: BorderSide(color: Colors.white, width: 1.5),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(6)),
                              borderSide: BorderSide(color: Colors.white54, width: 1),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: _sendProductCard,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text('Set', style: TextStyle(color: Color(0xFF9CBF8F), fontSize: 12, fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE8F5EE))),
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Bargain price button
            GestureDetector(
              onTap: () {
                setState(() => _showProductCard = !_showProductCard);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF5EE),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFB8DFC8), width: 1.5),
                ),
                child: const Text(
                  'Bargain\nprice',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, color: Color(0xFF5BA07A), height: 1.3, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Text input
            Expanded(
              child: Container(
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F6E2),
                  borderRadius: BorderRadius.circular(21),
                  border: Border.all(color: const Color(0xFFB8DFC8)),
                ),
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Type a message',
                    hintStyle: TextStyle(color: Color(0xFF8CB9A3), fontSize: 13),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Send button
            GestureDetector(
              onTap: _sendMessage,
              child: Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                  color: Color(0xFF7DC9A0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add, color: Colors.white, size: 24),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _priceController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}