import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/app_user_model.dart';

class UserService {
  UserService._();
  static final UserService instance = UserService._();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<AppUserModel>> getAllUsers(String currentUid) {
    return _firestore.collection('users').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => AppUserModel.fromMap(doc.data()))
          .where((user) => user.uid != currentUid)
          .toList();
    });
  }

  Future<AppUserModel?> getUserById(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return AppUserModel.fromMap(doc.data()!);
  }
}
