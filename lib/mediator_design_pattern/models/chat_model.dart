class ChatModel {
  final String id;
  final String type; // single | group
  final String? name;
  final String? imageUrl;
  final String createdBy;
  final List<String> members;
  final List<String> admins;
  final String lastMessage;
  final String lastMessageType;
  final String lastMessageSenderId;
  final int lastMessageAt;
  final int createdAt;
  final int updatedAt;
  final bool isDeleted;

  ChatModel({
    required this.id,
    required this.type,
    this.name,
    this.imageUrl,
    required this.createdBy,
    required this.members,
    required this.admins,
    required this.lastMessage,
    required this.lastMessageType,
    required this.lastMessageSenderId,
    required this.lastMessageAt,
    required this.createdAt,
    required this.updatedAt,
    required this.isDeleted,
  });

  factory ChatModel.fromMap(Map<String, dynamic> map) {
    return ChatModel(
      id: map['id'] ?? '',
      type: map['type'] ?? 'single',
      name: map['name'],
      imageUrl: map['imageUrl'],
      createdBy: map['createdBy'] ?? '',
      members: List<String>.from(map['members'] ?? []),
      admins: List<String>.from(map['admins'] ?? []),
      lastMessage: map['lastMessage'] ?? '',
      lastMessageType: map['lastMessageType'] ?? '',
      lastMessageSenderId: map['lastMessageSenderId'] ?? '',
      lastMessageAt: map['lastMessageAt'] ?? 0,
      createdAt: map['createdAt'] ?? 0,
      updatedAt: map['updatedAt'] ?? 0,
      isDeleted: map['isDeleted'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'name': name,
      'imageUrl': imageUrl,
      'createdBy': createdBy,
      'members': members,
      'admins': admins,
      'lastMessage': lastMessage,
      'lastMessageType': lastMessageType,
      'lastMessageSenderId': lastMessageSenderId,
      'lastMessageAt': lastMessageAt,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'isDeleted': isDeleted,
    };
  }
}
