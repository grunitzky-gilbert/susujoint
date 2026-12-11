
import 'package:cloud_firestore/cloud_firestore.dart';

class gNotificationModel {
  String Screen;
  String message;
  DateTime time;


  gNotificationModel({
    required this.Screen,
    required this.message,
    required this.time,
  });

  Map<String, dynamic> toJson() {
    return {
      "Screen": this.Screen,
      "message": this.message,
      "time": this.time,

    };
  }

  factory gNotificationModel.fromSnapshot(DocumentSnapshot doc) {
    String Screen = doc['Screen'];
    String message =doc['message'];
    DateTime time = doc['time'].toDate();
    return gNotificationModel(Screen: Screen,  message: message, time: time);
  }
}
