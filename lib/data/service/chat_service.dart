import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/app_user_model.dart';
import '../model/chat_model.dart';
import '../model/message_model.dart';

class ChatService {
  ChatService._();
  static final ChatService instance = ChatService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get currentUid => _auth.currentUser!.uid;

  Future<String> startOrOpenPrivateChat({
    required AppUserModel otherUser,
  }) async {
    final myUid = currentUid;

    final users = [myUid, otherUser.uid]..sort();
    final chatId = users.join('_');

    final chatRef = _firestore.collection('chats').doc(chatId);
    final chatDoc = await chatRef.get();

    if (!chatDoc.exists) {
      await chatRef.set({
        'chatId': chatId,
        'isGroup': false,
        'users': users,
        'lastMessage': '',
        'lastMessageType': 'text',
        'lastMessageSenderId': '',
        'lastMessageTime': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'unreadCounts': {
          myUid: 0,
          otherUser.uid: 0,
        },
      });
    }

    return chatId;
  }

  Stream<List<ChatModel>> getMyChats() {
    return _firestore
        .collection('chats')
        .where('users', arrayContains: currentUid)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ChatModel.fromMap(doc.data()))
          .toList();
    });
  }

  Stream<List<MessageModel>> getMessages(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => MessageModel.fromMap(doc.data()))
          .toList();
    });
  }

  Future<void> sendMessage({
    required String chatId,
    required String receiverId,
    required String text,
  }) async {
    final myUid = currentUid;

    final messageRef = _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .doc();

    final chatRef = _firestore.collection('chats').doc(chatId);

    await _firestore.runTransaction((transaction) async {
      final chatDoc = await transaction.get(chatRef);

      if (!chatDoc.exists) {
        throw Exception("Chat not found");
      }

      final chatData = chatDoc.data()!;
      final unreadCounts = Map<String, dynamic>.from(chatData['unreadCounts'] ?? {});

      unreadCounts[receiverId] = (unreadCounts[receiverId] ?? 0) + 1;

      transaction.set(messageRef, {
        'messageId': messageRef.id,
        'senderId': myUid,
        'receiverId': receiverId,
        'text': text.trim(),
        'type': 'text',
        'seen': false,
        'createdAt': FieldValue.serverTimestamp(),
      });

      transaction.update(chatRef, {
        'lastMessage': text.trim(),
        'lastMessageType': 'text',
        'lastMessageSenderId': myUid,
        'lastMessageTime': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
        'unreadCounts': unreadCounts,
      });
    });
  }

  Future<void> markMessagesAsRead({
    required String chatId,
    required String myUid,
  }) async {
    final chatRef = _firestore.collection('chats').doc(chatId);

    await chatRef.update({
      'unreadCounts.$myUid': 0,
    });
  }
}
