import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:susujoints/model/model.dart';
import '../services/database_services.dart';

class userController extends GetxController{
  //userController user=Get.find();
  final DatabaseService database=DatabaseService();
  var users =<user_model>[].obs;


  @override
  void onReady() {
    // TODO: implement onReady
    users.bindStream(database.getUsers());

    super.onReady();
  }

  @override
  void onInit(){
    users.bindStream(database.getUsers());

    super.onInit();
  }

}