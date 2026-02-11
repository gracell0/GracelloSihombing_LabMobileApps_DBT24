class Contact {
  final String name;
  final String message;
  final String time;
  final String avatarUrl;
  final bool isOnline;

  Contact({
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
    this.isOnline = false,
  });
}