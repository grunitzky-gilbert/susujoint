import 'package:cloud_firestore/cloud_firestore.dart';

class GnotificationProvider {
  final FirebaseFirestore firebaseFirestore;
  GnotificationProvider({required this.firebaseFirestore});

  Future<void> updateDataFirestore(String collectionPath, String path, Map<String, String> dataNeedUpdate) {
    return firebaseFirestore.collection(collectionPath).doc(path).update(dataNeedUpdate);
  }

  Stream<QuerySnapshot> getNotificationStreamFireStore(String email, int limit, String? textSearch) {
    if (textSearch?.isNotEmpty == true) {
      return firebaseFirestore
          .collection("General")
          .doc("Notification")
          .collection(email)
          .limit(limit)
          .snapshots();
    } else {
      return firebaseFirestore.collection("General").doc("Notification").collection(email).limit(limit).snapshots();
    }
  }
}
