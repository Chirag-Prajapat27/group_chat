import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firebase_constants.dart';
import '../models/chat_model.dart';
import '../models/message_model.dart';

class ChatRepository {
  final FirebaseFirestore _firestore;

  ChatRepository(this._firestore);

  CollectionReference<Map<String, dynamic>> get _chatRef =>
      _firestore.collection(FirebaseConstants.chats);

  CollectionReference<Map<String, dynamic>> get _userRef =>
      _firestore.collection(FirebaseConstants.users);

  Stream<List<ChatModel>> getUserChats(String userId) {
    return _chatRef
        .where('members', arrayContains: userId)
        .where('isDeleted', isEqualTo: false)
        .orderBy('lastMessageAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((e) => ChatModel.fromMap(e.data())).toList(),
        );
  }

  Stream<List<MessageModel>> getMessages(String chatId) {
    return _chatRef
        .doc(chatId)
        .collection(FirebaseConstants.messages)
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((e) => MessageModel.fromMap(e.data())).toList(),
        );
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> getAllUsers() {
    return _userRef.snapshots();
  }

  Future<DocumentSnapshot<Map<String, dynamic>>> getChatById(String chatId) {
    return _chatRef.doc(chatId).get();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> findSingleChat(
    List<String> members,
  ) {
    return _chatRef
        .where('type', isEqualTo: 'single')
        .where('members', arrayContainsAny: members)
        .get();
  }

  Future<void> createChat(ChatModel chat) async {
    await _chatRef.doc(chat.id).set(chat.toMap());
  }

  Future<void> sendMessage(MessageModel message) async {
    final batch = _firestore.batch();

    final messageRef = _chatRef
        .doc(message.chatId)
        .collection(FirebaseConstants.messages)
        .doc(message.id);

    batch.set(messageRef, message.toMap());

    final chatRef = _chatRef.doc(message.chatId);
    batch.update(chatRef, {
      'lastMessage': message.message,
      'lastMessageType': message.messageType,
      'lastMessageSenderId': message.senderId,
      'lastMessageAt': message.createdAt,
      'updatedAt': message.createdAt,
    });

    await batch.commit();
  }

  Future<void> updateGroup({
    required String chatId,
    required String name,
    required List<String> members,
    required List<String> admins,
  }) async {
    await _chatRef.doc(chatId).update({
      'name': name,
      'members': members,
      'admins': admins,
      'updatedAt': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> addMembers({
    required String chatId,
    required List<String> newMembers,
  }) async {
    await _chatRef.doc(chatId).update({
      'members': FieldValue.arrayUnion(newMembers),
      'updatedAt': DateTime.now().millisecondsSinceEpoch,
    });
  }

  Future<void> removeMember({
    required String chatId,
    required String userId,
  }) async {
    await _chatRef.doc(chatId).update({
      'members': FieldValue.arrayRemove([userId]),
      'admins': FieldValue.arrayRemove([userId]),
      'updatedAt': DateTime.now().millisecondsSinceEpoch,
    });
  }
}
