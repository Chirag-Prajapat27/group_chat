class MessageModel {
  final String id;
  final String chatId;
  final String senderId;
  final String senderName;
  final String message;
  final String messageType;
  final int createdAt;
  final List<String> seenBy;
  final List<String> deletedFor;
  final String? replyToMessageId;

  MessageModel({
    required this.id,
    required this.chatId,
    required this.senderId,
    required this.senderName,
    required this.message,
    required this.messageType,
    required this.createdAt,
    required this.seenBy,
    required this.deletedFor,
    this.replyToMessageId,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'] ?? '',
      chatId: map['chatId'] ?? '',
      senderId: map['senderId'] ?? '',
      senderName: map['senderName'] ?? '',
      message: map['message'] ?? '',
      messageType: map['messageType'] ?? 'text',
      createdAt: map['createdAt'] ?? 0,
      seenBy: List<String>.from(map['seenBy'] ?? []),
      deletedFor: List<String>.from(map['deletedFor'] ?? []),
      replyToMessageId: map['replyToMessageId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'chatId': chatId,
      'senderId': senderId,
      'senderName': senderName,
      'message': message,
      'messageType': messageType,
      'createdAt': createdAt,
      'seenBy': seenBy,
      'deletedFor': deletedFor,
      'replyToMessageId': replyToMessageId,
    };
  }
}
