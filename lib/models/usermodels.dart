import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String uId;
  String email;
  String userDeviceToken;
  bool isAdmin;
  bool isActive;
  DateTime createdOn;

  UserModel({
    required this.uId,
    required this.email,
    required this.userDeviceToken,
    required this.isAdmin,
    required this.isActive,
    required this.createdOn,
  });

  Map<String, dynamic> toMap() {
    return {
      'uId': uId,
      'email': email,
      'userDeviceToken': userDeviceToken,
      'isAdmin': isAdmin,
      'isActive': isActive,
      'createdOn': Timestamp.fromDate(createdOn),
    };
  }
}
