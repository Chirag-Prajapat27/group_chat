import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String chatId;
  final bool isGroup;
  final List<String> users;
  final String lastMessage;
  final String lastMessageType;
  final String lastMessageSenderId;
  final DateTime? lastMessageTime;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Map<String, dynamic> unreadCounts;

  ChatModel({
    required this.chatId,
    required this.isGroup,
    required this.users,
    required this.lastMessage,
    required this.lastMessageType,
    required this.lastMessageSenderId,
    required this.lastMessageTime,
    required this.createdAt,
    required this.updatedAt,
    required this.unreadCounts,
  });

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
      chatId: map['chatId'] ?? '',
      isGroup: map['isGroup'] ?? false,
      users: List<String>.from(map['users'] ?? []),
      lastMessage: map['lastMessage'] ?? '',
      lastMessageType: map['lastMessageType'] ?? 'text',
      lastMessageSenderId: map['lastMessageSenderId'] ?? '',
      lastMessageTime: map['lastMessageTime'] != null
          ? (map['lastMessageTime'] as Timestamp).toDate()
          : null,
      createdAt: map['createdAt'] != null
          ? (map['createdAt'] as Timestamp).toDate()
          : null,
      updatedAt: map['updatedAt'] != null
          ? (map['updatedAt'] as Timestamp).toDate()
          : null,
      unreadCounts: Map<String, dynamic>.from(map['unreadCounts'] ?? {}),
    );
  }
}
