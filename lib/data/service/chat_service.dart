import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../model/app_user_model.dart';
import '../model/chat_model.dart';
import '../model/message_model.dart';
import '../model/user_model.dart';

class ChatService {
  ChatService._();
  static final ChatService instance = ChatService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String get currentUid => _auth.currentUser!.uid;

  // ==========================
  // CREATE GROUP CHAT
  // ==========================
  Future<String> createGroupChat({
    required String groupName,
    required List<UserModel> selectedUsers,
  }) async {
    final uid = currentUid;

    final allMembers = <String>{uid};

    for (final user in selectedUsers) {
      allMembers.add(user.uid);
    }

    final users = allMembers.toList();

    final Map<String, dynamic> unreadCounts = {
      for (var userId in users) userId: 0,
    };

    final docRef = _firestore.collection('chats').doc();

    await docRef.set({
      "chatId": docRef.id,
      "isGroup": true,
      "groupName": groupName.trim(),
      "groupImage": "",
      "createdBy": uid,
      "admins": [uid],
      "users": users,
      "lastMessage": "",
      "lastMessageType": "text",
      "lastMessageSenderId": "",
      "lastMessageTime": FieldValue.serverTimestamp(),
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
      "unreadCounts": unreadCounts,
    });

    return docRef.id;
  }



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

  // ==========================
  // GET MY CHAT LIST (PRIVATE + GROUP)
  // ==========================
  Stream<List<ChatModel>> getMyChats() {
    return _firestore
        .collection('chats')
        .where('users', arrayContains: currentUid)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => ChatModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  // ==========================
  // ADD MEMBERS TO GROUP
  // ==========================
  Future<void> addMembersToGroup({
    required String chatId,
    required List<UserModel> newUsers,
  }) async {
    final chatRef = _firestore.collection('chats').doc(chatId);

    final chatDoc = await chatRef.get();

    if (!chatDoc.exists) {
      throw Exception("Group not found");
    }

    final data = chatDoc.data()!;
    final List<String> existingUsers = List<String>.from(data['users'] ?? []);
    final Map<String, dynamic> unreadCounts =
    Map<String, dynamic>.from(data['unreadCounts'] ?? {});

    for (final user in newUsers) {
      if (!existingUsers.contains(user.uid)) {
        existingUsers.add(user.uid);
        unreadCounts[user.uid] = 0;
      }
    }

    await chatRef.update({
      "users": existingUsers,
      "unreadCounts": unreadCounts,
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }


  // ==========================
  // READ CHAT MESSAGES
  // ==========================
  Stream<QuerySnapshot<Map<String, dynamic>>> getMessages(String chatId) {
    return _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  // ==========================
  // SEND MESSAGE (GROUP OR PRIVATE)
  // ==========================
  Future<void> sendMessage({
    required String chatId,
    required String text,
  }) async {
    if (text.trim().isEmpty) return;

    final uid = currentUid;
    final chatRef = _firestore.collection('chats').doc(chatId);

    final chatDoc = await chatRef.get();
    if (!chatDoc.exists) throw Exception("Chat not found");

    final chatData = chatDoc.data()!;
    final users = List<String>.from(chatData['users'] ?? []);
    final unreadCounts =
    Map<String, dynamic>.from(chatData['unreadCounts'] ?? {});

    for (final userId in users) {
      if (userId == uid) {
        unreadCounts[userId] = 0;
      } else {
        unreadCounts[userId] = (unreadCounts[userId] ?? 0) + 1;
      }
    }

    final msgRef = chatRef.collection('messages').doc();

    await msgRef.set({
      "messageId": msgRef.id,
      "senderId": uid,
      "text": text.trim(),
      "type": "text",
      "seenBy": [uid],
      "createdAt": FieldValue.serverTimestamp(),
    });

    await chatRef.update({
      "lastMessage": text.trim(),
      "lastMessageType": "text",
      "lastMessageSenderId": uid,
      "lastMessageTime": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
      "unreadCounts": unreadCounts,
    });
  }

  // ==========================
  // RESET MY UNREAD COUNT
  // ==========================
  Future<void> resetUnreadCount(String chatId) async {
    await _firestore.collection('chats').doc(chatId).update({
      "unreadCounts.$currentUid": 0,
    });
  }

  // ==========================
  // GET ALL USERS (for selection)
  // ==========================
  Stream<List<UserModel>> getAllUsers() {
    return _firestore.collection('users').snapshots().map((snapshot) {
      return snapshot.docs
          .where((doc) => doc.id != currentUid)
          .map((doc) => UserModel.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

}
