class ChatMessageModel {
  final String role; // user or assistant
  final String content;
  final bool isLoading;

  ChatMessageModel({
    required this.role,
    required this.content,
    this.isLoading = false,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      role: json['role'] ?? '',
      content: json['content'] ?? '',
      isLoading: json['isLoading'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'role': role,
      'content': content,
      'isLoading': isLoading,
    };
  }
}