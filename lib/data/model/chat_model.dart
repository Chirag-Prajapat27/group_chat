import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String chatId;
  final String name;
  final String profileUrl;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount;

  ChatModel({
    required this.chatId,
    required this.name,
    required this.profileUrl,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.unreadCount,
  });

  factory ChatModel.fromFirestore(
      String chatId, Map<String, dynamic> data) {
    return ChatModel(
      chatId: chatId,
      name: data['name'] ?? '',
      profileUrl: data['profileUrl'] ?? '',
      lastMessage: data['lastMessage'] ?? '',
      lastMessageTime:
      (data['lastMessageTime'] as Timestamp).toDate(),
      unreadCount: data['unreadCount'] ?? 0,
    );
  }
}
