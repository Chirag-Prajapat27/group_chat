import 'package:cloud_firestore/cloud_firestore.dart';

class ChatModel {
  final String chatId;
  final bool isGroup;
  final String groupName;
  final String groupImage;
  final String createdBy;
  final List<String> admins;
  final List<String> users;
  final String lastMessage;
  final String lastMessageType;
  final String lastMessageSenderId;
  final Timestamp? lastMessageTime;
  final Timestamp? createdAt;
  final Timestamp? updatedAt;
  final Map<String, dynamic> unreadCounts;

  ChatModel({
    required this.chatId,
    required this.isGroup,
    required this.groupName,
    required this.groupImage,
    required this.createdBy,
    required this.admins,
    required this.users,
    required this.lastMessage,
    required this.lastMessageType,
    required this.lastMessageSenderId,
    required this.lastMessageTime,
    required this.createdAt,
    required this.updatedAt,
    required this.unreadCounts,
  });

  factory ChatModel.fromMap(Map<String, dynamic> map, String docId) {
    return ChatModel(
      chatId: docId,
      isGroup: map['isGroup'] ?? false,
      groupName: map['groupName'] ?? '',
      groupImage: map['groupImage'] ?? '',
      createdBy: map['createdBy'] ?? '',
      admins: List<String>.from(map['admins'] ?? []),
      users: List<String>.from(map['users'] ?? []),
      lastMessage: map['lastMessage'] ?? '',
      lastMessageType: map['lastMessageType'] ?? 'text',
      lastMessageSenderId: map['lastMessageSenderId'] ?? '',
      lastMessageTime: map['lastMessageTime'],
      createdAt: map['createdAt'],
      updatedAt: map['updatedAt'],
      unreadCounts: Map<String, dynamic>.from(map['unreadCounts'] ?? {}),
    );
  }
}
