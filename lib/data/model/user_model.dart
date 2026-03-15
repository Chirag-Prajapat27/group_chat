import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {

  final String uid;
  final String name;
  final String phone;
  final String profile;
  final bool online;
  final DateTime? lastSeen;

  UserModel({
    required this.uid,
    required this.name,
    required this.phone,
    required this.profile,
    required this.online,
    required this.lastSeen,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "name": name,
      "phone": phone,
      "profile": profile,
      'online': online,
      'lastSeen': lastSeen != null ? Timestamp.fromDate(lastSeen!) : null,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map, String docId) {
    return UserModel(
      uid: map['uid'],
      name: map['name'],
      phone: map['phone'],
      profile: map['profile'],
      online: map['online'] ?? false,
      lastSeen: map['lastSeen'] != null
          ? (map['lastSeen'] as Timestamp).toDate()
          : null,
    );
  }
}
