class ChatMessage {
  final String role;
  final String content;
  final DateTime time;

  ChatMessage({
    required this.role,
    required this.content,
    required this.time,
  });

  Map<String, dynamic> toJson() => {
    'role': role,
    'content': content,
    'time': time.toIso8601String(),
  };

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      role: json['role'],
      content: json['content'],
      time: DateTime.parse(json['time']),
    );
  }
}