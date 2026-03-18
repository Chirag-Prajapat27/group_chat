
import '../../mediator_design_pattern/models/chat_model.dart';

abstract class ChatMediator {
  Future<ChatModel> openOrCreateSingleChat({
    required String currentUserId,
    required String otherUserId,
  });

  Future<ChatModel> createGroup({
    required String currentUserId,
    required String groupName,
    required List<String> memberIds,
  });

  Future<void> sendTextMessage({
    required ChatModel chat,
    required String senderId,
    required String senderName,
    required String text,
  });

  Future<void> editGroup({
    required String chatId,
    required String groupName,
    required List<String> members,
    required List<String> admins,
  });

  Future<void> addUsersToGroup({
    required String chatId,
    required List<String> userIds,
  });

  Future<void> removeUserFromGroup({
    required String chatId,
    required String userId,
  });
}
