import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import '../model/chat_model.dart';
import '../model/user_model.dart';

class ChatService {
  ChatService._();
  static final ChatService instance = ChatService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<List<ChatModel>> getChats(String userId) {

    debugPrint("userId: $userId");

    return _firestore
        .collection('chats')
        .where('users', arrayContains: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ChatModel.fromFirestore(doc.id, doc.data());
      }).toList();
    });
  }

  Future<String> startOrOpenPrivateChat({ required UserModel otherUser }) async {
    final currentUser = _auth.currentUser;

    if (currentUser == null) {
      throw Exception("User not logged in");
    }

    final myUid = currentUser.uid;

    /// deterministic chat id (same for both users)
    final members = [myUid, otherUser.uid]..sort();
    final chatId = members.join("_");

    final chatRef = _firestore.collection('chats').doc(chatId);
    final chatDoc = await chatRef.get();

    if (!chatDoc.exists) {
      await chatRef.set({
        "chatId": chatId,
        "isGroup": false,
        "members": members,
        "memberDetails": {
          myUid: {
            "uid": myUid,
          },
          otherUser.uid: {
            "uid": otherUser.uid,
            "name": otherUser.name,
            "profile": otherUser.profile,
            "phone": otherUser.phone,
          },
        },
        "lastMessage": "",
        "lastMessageType": "text",
        "lastMessageSenderId": "",
        "lastMessageTime": FieldValue.serverTimestamp(),
        "createdAt": FieldValue.serverTimestamp(),
        "updatedAt": FieldValue.serverTimestamp(),
        "unreadCounts": {
          myUid: 0,
          otherUser.uid: 0,
        },
      });
    }

    return chatId;
  }

}
