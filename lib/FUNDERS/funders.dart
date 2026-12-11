import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/transactionController.dart';
import '../model/group_model.dart';
import '../model/transaction_model.dart';
import '../widget/loading_view.dart';
import '../widget/transaction_item.dart';

class myFounderScreen extends StatefulWidget {
  final group_model group;
  myFounderScreen({super.key,required this.group});

  @override
  State<myFounderScreen> createState() => _myFounderScreenState(group: this.group);
}

class _myFounderScreenState extends State<myFounderScreen> {
  final group_model group;
  _myFounderScreenState({required this.group});

  final transactionController transaction = Get.put(transactionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     // backgroundColor: Colors.transparent,
      appBar: AppBar(

        title: const Text("Fundings",style: TextStyle(fontSize: 20,color:Colors.white,fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepPurple,
        automaticallyImplyLeading: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),

      body:group.counter==0?Text('No record found ', maxLines: 1, style: TextStyle(color: Colors.black),):SingleChildScrollView(
        child:  StreamBuilder<QuerySnapshot>(
          stream:FirebaseFirestore.instance.collection("funding").where('fundingDate',isEqualTo: group.next_funding_date).snapshots(),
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
      ),  ),
    );
  }

}
