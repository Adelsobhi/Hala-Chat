class MyUser {
  static const String collectionName = 'users';

  final String id;
  final String fullName;
  final String email;

  MyUser({required this.id, required this.fullName, required this.email});

  // from map (Firebase / API)
  MyUser.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'] as String,
        fullName: json['fullName'] as String,
        email: json['email'] as String,
      );

  // to map (save to Firebase / API)
  Map<String, dynamic> toJson() {
    return {'id': id, 'fullName': fullName, 'email': email};
  }

}
