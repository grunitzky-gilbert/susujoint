import 'package:cloud_firestore/cloud_firestore.dart';

class update_out_earning{
  update_am(double amount){
    FirebaseFirestore.instance.collection("CodeVista_susujoint").doc("balance").get().then((valueA) {
      if (valueA.exists) {
        var gf=valueA.data()!;
        FirebaseFirestore.instance.collection("CodeVista_susujoint").doc("balance").set({
          "wealth":gf['wealth']+amount,
        });
      }else{
        FirebaseFirestore.instance.collection("CodeVista_susujoint").doc("balance").set({
          "wealth":amount,
        });
      }
    });
  }
}