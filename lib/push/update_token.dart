import 'dart:convert' as convert;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
class send_user_push_update{
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;


  send_user_push_notification_update(String token,String message,String title) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization: Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5'} as Map<String, String>;
    Map data={
      "message": {
        "to": {"firebaseToken":token},
        "template": "N2W6JANX1Y47HPQF87VZT8FJCA8A",
        "data": {"title":title,"message":message}
      }
    };
    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);
    if(!kIsWeb && response.statusCode !=200){
      var  fcmToken=await firebaseMessaging.getToken();
      FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
        "user_token": "${fcmToken}"
      });

    }else if(response.statusCode !=200){
      var  fcmToken=await firebaseMessaging.getToken(vapidKey:'dQnygQMNXtGAJaEXXg4djHCMttwRvl5-E8c66GUi04o');

      FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
        "user_token":"${fcmToken}"
      });

    }
  }
}
