
import 'package:cloud_firestore/cloud_firestore.dart';

class inboxModel {
  String id;
  String avatar;
  String name;
  String message;
  String time;
  bool status;

  inboxModel({
    required this.id,
    required this.avatar,
    required this.name,
    required this.message,
    required this.time,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      "id": this.id,
      "avatar": this.avatar,
      "name": this.name,
      "message": this.message,
      "time": this.time,
      "status": this.status,
    };
  }

  factory inboxModel.fromSnapshot(DocumentSnapshot doc) {
    String id = doc['id'];
    String avatar = doc['avatar'];
    String name = doc['name'];
    String message =doc['message'];
    String time = doc['time'];
    bool status = doc['status'];
    return inboxModel(id: id, avatar: avatar, name: name, message: message, time: time,status:status);
  }
}
