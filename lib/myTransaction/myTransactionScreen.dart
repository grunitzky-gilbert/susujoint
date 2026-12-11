import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/transactionController.dart';
import '../model/transaction_model.dart';
import '../responsive.dart';
import '../widget/loading_view.dart';
import '../widget/transaction_item.dart';

class myTransactionScreen extends StatefulWidget {
  const myTransactionScreen({super.key});

  @override
  State<myTransactionScreen> createState() => _myTransactionScreenState();
}

class _myTransactionScreenState extends State<myTransactionScreen> {
  final transactionController transaction = Get.put(transactionController());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(

        title: const Text("Transactions",style: TextStyle(fontSize: 20,color:Colors.white,fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        automaticallyImplyLeading: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: StreamBuilder<QuerySnapshot>(
              stream:FirebaseFirestore.instance.collection("funding").where('payeeUid',isEqualTo: FirebaseAuth.instance.currentUser?.uid.toString()).snapshots(),
              builder: (context,snapshot){
                if(snapshot.hasError){
                  return Text(snapshot.error.toString());
                }
                if(!(snapshot.hasData)){
                  return LoadingView();
                }

                List<transaction_model>transactions =snapshot.data!.docs.map((doc) => transaction_model.fromSnapshot(doc)).toList();

                return Column(
                  children: List.generate(
                    transactions.length,
                        (index) => TransactionItem(transactions[index]),
                  ),
                );
              }
        ),
          ),  ),
      ),
    );
  }

}
