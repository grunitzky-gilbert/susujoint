import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/widget/loading_view.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import '../constants/kamame.dart';
import '../home/dashboardScreen.dart';
import '../mailer/send_mail.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class fundingScreen extends StatefulWidget {
  final user_model user;
 final  group_model group;
 final  String display_text;
 final  String transaction_id;
 final String provider;
 final String account_number;
   fundingScreen({super.key,required this.user,required this.group,required this.display_text,required this.transaction_id,required this.account_number,required this.provider});
  @override
  State<fundingScreen> createState() => _fundingScreenState(user: this.user, group: this.group,display_text:this.display_text,transaction_id:this.transaction_id, account_number: this.account_number, provider: this.provider);
}

class _fundingScreenState extends State<fundingScreen> {
  final user_model user;
  final  group_model group;
  final String display_text;
  final String transaction_id;
  final String provider;
  final String account_number;
  _fundingScreenState({required this.user,required this.group,required this.display_text,required this.transaction_id,required this.account_number,required this.provider});
  bool isLoading=false;
  int payment_position=0;
  int funding_counter=0;
  String name="";
  String nId="";
  String nEmail="";
  late user_model mUsers;
   FirebaseAnalytics analytics = FirebaseAnalytics.instance;

  @override
  void initState() {
    // TODO: implement initState
    FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").doc(group.next_funding_reciepient_uid).get().then((payment_position_counter) {
      setState(() {
        payment_position=payment_position_counter['position'];
      });
      if(payment_position_counter['position']==group.g_size && group.counter+1>group.g_size-1){
        FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").where("position",isEqualTo:1).get().then((next_receiver) {
          var myDb=next_receiver.docs.first.data();
          setState(() {
            name=myDb['name'];
            nId=myDb['id'];
            nEmail=myDb['email'];
          });
        });
      }else{
        if(payment_position_counter['position']<group.g_size){
          FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").where("position",isEqualTo:payment_position_counter['position']+1).get().then((next_receiver) {
            var myDb=next_receiver.docs.first.data();
            setState(() {
              name=myDb['name'];
              nId=myDb['user_id'];
              nEmail=myDb['email'];
            });
          });
        }

      }

    });



    FirebaseFirestore.instance.collection("users").doc(group.next_funding_reciepient_uid).get().then((valueMM) {
      var df = valueMM.data()!;
     mUsers = new user_model(user_name: df['user_name'],
          user_email: df['user_email'],
          user_phone: df['user_phone'],
          user_country: df['user_country'],
          user_city: df['user_city'],
          user_address: df['user_address'],
          user_sex: df['user_sex'],
          user_photo: df['user_photo'],
          user_asset: df['user_asset'],
          user_balance: df['user_balance'],
          user_g_name: df['user_g_name'],
          user_token: df['user_token'],
          user_r_date: df['user_r_date'].toDate(),
          user_bob: df['user_bob'],
          pp: df['pp'],
          user_last_payment_date: df['user_last_payment_date'].toDate(), recipient_code: df['recipient_code']);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text("Funding"),
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ) ,
      body:SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
              children: [
                const SizedBox(height: 10,),
                Text("${widget.display_text} and  finish to proceed"),
                const SizedBox(height: 10,),
                ElevatedButton(
                  style:ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                  onPressed: () {
                    //verify transaction below

                    Account_valiadation();

                  },
                  child:const Text('FINISH'),
                )

              ],
            ),
          ),
        ),
      ) ,
    );
  }
  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: Text('funding please wait..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    );
  }
  void loader(BuildContext context) async {
    setState(() {
      isLoading = true;
    });

    await _showAlertDialog(context);

    // Simulate authentication
    await Future.delayed(Duration(seconds: 20));

    setState(() {
      isLoading = false;
    });
  }
  Account_valiadation() async{
    loader( context);
    final url=Uri.parse("https://api.paystack.co/transaction/verify/${widget.transaction_id}");
    Map<String,String>headers={'Authorization':'Bearer ${ka_ma_me.gbovialolo}','Content-Type':'application/json'};
    http.Response response=await http.get(
      url,
      headers:headers,
    );
    final Map data3=convert.jsonDecode(response.body);
    var accessCode=data3['data'];
    if(accessCode['status']=="success"){
      //new Script

      //first check whom the beneficiary is going to be
      if(group.counter<=(group.g_size-1)){
        //this is where i will track the current beneficiary
        FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
          'payeeName': user.user_name,
          'receipientName': group.next_funding_reciepient_name,
          'fundingDate':group.next_funding_date ,
          'paidDate': DateTime.now(),
          'reciepientUid': group.next_funding_reciepient_uid,
          'payeeUid': FirebaseAuth.instance.currentUser?.uid.toString(),
          'payeePhoto': user.user_photo,
          'fundingAmount': group.funding_amount,
          'groupName': group.group_name,
          'transactionType': "FUNDING",
          "payment_method":"momo",
          "provider":provider,
          "user_account_number":account_number,
          "transaction_id":transaction_id
        }).whenComplete(() {
          FirebaseFirestore.instance.collection("users").doc(group.next_funding_reciepient_uid).update({
            "user_asset":user.user_asset+ int.parse(group.funding_amount),
          }).whenComplete(() {
            // update current user_last_payment_date DateTime.now()
            FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
              "user_last_payment_date":group.next_funding_date,
            });

          });
        });

        FirebaseFirestore.instance.collection('General').doc("Notification").collection(user.user_name).add({
          "Screen": "asset",
          "message": "GHs${group.funding_amount} paid into asset by ${user.user_name}",
          "time": DateTime.now(),
        });


      }


      if(group.counter+1>=group.g_size-1 ){
        //this is where i will change the current beneficiary
        if(group.funding_duration=="WEEKLY"){
          FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
            "next_funding_reciepient_uid":nId,
            "next_funding_reciepient_name":name,
            "next_funding_date":DateTime.now().add(Duration(days:7)),
            "counter":0,
          });

        }
        if(group.funding_duration=="MONTHLY"){
          FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
            "next_funding_reciepient_uid":nId,
            "next_funding_reciepient_name":name,
            "next_funding_date":DateTime.now().add(Duration(days:30)),
            "counter":0,

          });

        }
        if(group.funding_duration=="YEARLY"){
          FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
            "next_funding_reciepient_uid":nId,
            "next_funding_reciepient_name":name,
            "next_funding_date":DateTime.now().add(Duration(days:365)),
            "counter":0,

          });
        }


      }else{
        FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
          "counter":group.counter+1,
        });
      }


      // send notification
      //notify all users
      send_user_mail mail_user=new send_user_mail();
      mail_user.send_user_funding_receive_notification(user.user_email,group.funding_amount,user.user_name,"${DateTime.now()}","${group.funding_duration} from now");
      mail_user.send_user_setfunding_receive_notification(mUsers.user_email,group.funding_amount,mUsers.user_name,"${DateTime.now()}","${user.user_name}");

      FirebaseFirestore.instance.collection("group").doc(group.group_name).get().then((valuew) async {
        group_model? groupN;
        var gf=valuew.data()!;
        groupN=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);
        await analytics.logPurchase(
          currency: 'GHS',
          value: double.parse('${group.funding_amount}'),
          transactionId: widget.transaction_id,
          items: [
            AnalyticsEventItem(
              itemId: "S_${groupN.group_name}",
              itemName: groupN.group_name,
                price:double.parse('${group.funding_amount}')
            )
          ],
        );
        customSnackBar("Funding successful","You have successfully funded ${group.next_funding_reciepient_name}",Palette.success);
        //Navigator.of(context).pop();
        Get.offAll(() => dashboard(group: groupN!, user: user!,));
      });




    }else{

      customSnackBar("Funding failed","Funding is not successful. Make sure you have enough money in your account and try again",Palette.error);
      Get.offAll(() => dashboard(group: group!, user: user!,));

    }
  }
}
