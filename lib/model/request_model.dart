
import 'package:cloud_firestore/cloud_firestore.dart';

class request_model {
  String id;
  String avatar;
  String name;
  DateTime Date;
  String group_name;


  request_model({
    required this.id,
    required this.avatar,
    required this.name,
    required this.Date,
    required this.group_name,

  });

  Map<String, dynamic> toJson() {
    return {
      "id": this.id,
      "avatar": this.avatar,
      "name": this.name,
      "Date": this.Date,
      "group_name": this.group_name,

    };
  }

  factory request_model.fromSnapshot(DocumentSnapshot doc) {
    String id = doc['id'];
    String avatar = doc['avatar'];
    String name = doc['name'];
    DateTime Date =doc['Date'].toDate();
    String group_name =doc['group_name'];

    return request_model(id: id, avatar: avatar, name: name, Date: Date, group_name: group_name);
  }
}
