class UserModel {

  final String uid;
  final String name;
  final String phone;
  final String profile;

  UserModel({
    required this.uid,
    required this.name,
    required this.phone,
    required this.profile,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "name": name,
      "phone": phone,
      "profile": profile,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      name: map['name'],
      phone: map['phone'],
      profile: map['profile'],
    );
  }
}
