import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../constants/firestore_constants.dart';
import '../mailer/send_mail.dart';
import '../model/group_model.dart';
import '../model/message_chat.dart';
import 'package:http/http.dart' as http;
import '../model/user_model.dart';
import 'dart:convert' as convert;

import '../push/send_push.dart';

class ChatProvider {
  final FirebaseFirestore firebaseFirestore;
  final FirebaseStorage firebaseStorage;
  ChatProvider({required this.firebaseFirestore, required this.firebaseStorage});
  String? getPref(String key) {
    //return prefs.getString(key);
  }

  UploadTask uploadFile(File image, String fileName) {
    Reference reference = firebaseStorage.ref().child(fileName);
    UploadTask uploadTask = reference.putFile(image);
    return uploadTask;
  }

  Future<void> updateDataFirestore(String collectionPath, String docPath, Map<String, dynamic> dataNeedUpdate) {
    return firebaseFirestore.collection(collectionPath).doc(docPath).update(dataNeedUpdate);
  }

  Stream<QuerySnapshot> getChatStream(String groupChatId, int limit) {
    return firebaseFirestore
        .collection(FirestoreConstants.pathMessageCollection)
        .doc(groupChatId)
        .collection(groupChatId)
        .orderBy(FirestoreConstants.timestamp, descending: true)
        .limit(limit)
        .snapshots();
  }

  void sendMessage(String content, int type, String groupChatId, String currentUserId, String peerId,String name,String avatar,group_model group,user_model user) {
    DocumentReference documentReference = firebaseFirestore
        .collection(FirestoreConstants.pathMessageCollection)
        .doc(groupChatId)
        .collection(groupChatId)
        .doc(DateTime.now().millisecondsSinceEpoch.toString());

    MessageChat messageChat = MessageChat(
      idFrom: currentUserId,
      idTo: peerId,
      timestamp: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      type: type,
      avartar:avatar,

    );

    FirebaseFirestore.instance.runTransaction((transaction) async {
      transaction.set(
        documentReference,
        messageChat.toJson(),
      );
    });
    FirebaseFirestore.instance.collection('inbox').doc(groupChatId).collection('my_inbox').add({
      "id": currentUserId,
      "avatar": avatar,
      "name": name,
      "message": content,
      "time": DateTime.now().millisecondsSinceEpoch.toString(),
      "status": true,

    });

    //notify all users
    final pushmessage=send_user_mail();
    pushmessage.message_notification(group.group_members_token);

  }
}

class TypeMessage {
  static const text = 0;
  static const image = 1;
  static const sticker = 2;
}
