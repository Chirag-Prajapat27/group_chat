import '../../core/id_generator.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';
import '../repositories/chat_repository.dart';
import 'chat_mediator.dart';

class FirebaseChatMediator implements ChatMediator {
  final ChatRepository _repository;

  FirebaseChatMediator(this._repository);

  @override
  Future<ChatModel> openOrCreateSingleChat({
    required String currentUserId,
    required String otherUserId,
  }) async {
    final chats = await _repository.getUserChats(currentUserId).first;

    for (final chat in chats) {
      if (chat.type == 'single' &&
          chat.members.length == 2 &&
          chat.members.contains(otherUserId)) {
        return chat;
      }
    }

    final now = DateTime.now().millisecondsSinceEpoch;
    final chatId = IdGenerator.generateChatId();

    final chat = ChatModel(
      id: chatId,
      type: 'single',
      name: null,
      imageUrl: null,
      createdBy: currentUserId,
      members: [currentUserId, otherUserId],
      admins: [currentUserId],
      lastMessage: '',
      lastMessageType: '',
      lastMessageSenderId: '',
      lastMessageAt: now,
      createdAt: now,
      updatedAt: now,
      isDeleted: false,
    );

    await _repository.createChat(chat);
    return chat;
  }

  @override
  Future<ChatModel> createGroup({
    required String currentUserId,
    required String groupName,
    required List<String> memberIds,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final chatId = IdGenerator.generateChatId();

    final members = {...memberIds, currentUserId}.toList();

    final chat = ChatModel(
      id: chatId,
      type: 'group',
      name: groupName,
      imageUrl: null,
      createdBy: currentUserId,
      members: members,
      admins: [currentUserId],
      lastMessage: 'Group created',
      lastMessageType: 'system',
      lastMessageSenderId: currentUserId,
      lastMessageAt: now,
      createdAt: now,
      updatedAt: now,
      isDeleted: false,
    );

    await _repository.createChat(chat);

    await sendSystemMessage(
      chatId: chatId,
      senderId: currentUserId,
      senderName: 'System',
      text: '$groupName group created',
    );

    return chat;
  }

  @override
  Future<void> sendTextMessage({
    required ChatModel chat,
    required String senderId,
    required String senderName,
    required String text,
  }) async {
    if (text.trim().isEmpty) return;

    final message = MessageModel(
      id: IdGenerator.generateMessageId(),
      chatId: chat.id,
      senderId: senderId,
      senderName: senderName,
      message: text.trim(),
      messageType: 'text',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      seenBy: [senderId],
      deletedFor: [],
    );

    await _repository.sendMessage(message);
  }

  Future<void> sendSystemMessage({
    required String chatId,
    required String senderId,
    required String senderName,
    required String text,
  }) async {
    final message = MessageModel(
      id: IdGenerator.generateMessageId(),
      chatId: chatId,
      senderId: senderId,
      senderName: senderName,
      message: text,
      messageType: 'system',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      seenBy: [senderId],
      deletedFor: [],
    );

    await _repository.sendMessage(message);
  }

  @override
  Future<void> editGroup({
    required String chatId,
    required String groupName,
    required List<String> members,
    required List<String> admins,
  }) async {
    await _repository.updateGroup(
      chatId: chatId,
      name: groupName,
      members: members,
      admins: admins,
    );
  }

  @override
  Future<void> addUsersToGroup({
    required String chatId,
    required List<String> userIds,
  }) async {
    await _repository.addMembers(
      chatId: chatId,
      newMembers: userIds,
    );
  }

  @override
  Future<void> removeUserFromGroup({
    required String chatId,
    required String userId,
  }) async {
    await _repository.removeMember(
      chatId: chatId,
      userId: userId,
    );
  }
}
