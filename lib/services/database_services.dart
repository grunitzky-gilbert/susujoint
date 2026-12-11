

import "package:cloud_firestore/cloud_firestore.dart";
import 'package:firebase_auth/firebase_auth.dart';

import '../model/group_model.dart';
import '../model/transaction_model.dart';
import '../model/user_model.dart';


class DatabaseService{
  final FirebaseFirestore _firebaseFirestore=FirebaseFirestore.instance;
  FirebaseAuth auth = FirebaseAuth.instance;

  Stream<List<user_model>> getUsers(){
    return _firebaseFirestore.collection("users").orderBy("user_r_date").limit(20).snapshots()
        .map((snapshots) {
      return snapshots.docs.map((doc) => user_model.fromSnapshot(doc)).toList();
    });
  }
  Stream<List<transaction_model>> getTransactions(){
    return _firebaseFirestore
        .collection("funding")
        .orderBy("paidDate")
        .limit(20)
        .snapshots()
        .map((snapshots) {
      return snapshots.docs.map((doc) => transaction_model.fromSnapshot(doc)).toList();
    });
  }
  Stream<List<transaction_model>> getMyTransactions(){
    return _firebaseFirestore
        .collection("funding").where('reciepientUid',isEqualTo: FirebaseAuth.instance.currentUser?.uid.toString()).where('payeeUid',isEqualTo: FirebaseAuth.instance.currentUser?.uid.toString())
        .snapshots()
        .map((snapshots) {
      return snapshots.docs.map((doc) => transaction_model.fromSnapshot(doc)).toList();
    });
  }




}