import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/model/model.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;
import '../home/dashboardScreen.dart';
import '../mailer/send_mail.dart';
import '../push/send_push.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/balance_card.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import '../widget/custom_text_input.dart';
import '../widget/loading_view.dart';
import 'dart:convert' as convert;
import '../constants/kamame.dart';

class withdrawalScren extends StatefulWidget {
final user_model user;
   withdrawalScren({super.key,required this.user});
  @override
  State<withdrawalScren> createState() => _withdrawalScrenState(user: this.user);
}

class _withdrawalScrenState extends State<withdrawalScren> {
  final user_model user;

  _withdrawalScrenState({required this.user});
  final TextEditingController withdrawalController = new TextEditingController();
   String accunt_number="";
   String mode="";
  var uuid=Uuid();
  var transaction_id="";


  @override
  void initState() {
    FirebaseFirestore.instance.collection("user_payment_method").doc(FirebaseAuth.instance.currentUser!.uid.toString()).get().then((sank) {
      var pf=sank.data()!;
      if(pf['payment_method']=="momo"){
        setState(() {
          mode=pf['provider'];
          accunt_number=pf['user_account_number'];
          transaction_id=uuid.v1();
        });
        //make a call to momo payment function
      }
      if(pf['payment_method']=="card"){
        var cdd=pf['user_card'];
        setState(() {
          mode="card";
          accunt_number=cdd['cardNumber'];
        });
      }

    });
    super.initState();

  }

 bool isLloading=false;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title:  Text("WALLET",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
              children: [
                SizedBox(height: 10,),
                _buildBalance(),
                SizedBox(height: 10,),
                 const Text("ACCOUNT NUMBER"),
                Text("$accunt_number"),
                const SizedBox(height: 10,),
                CustomTextInput(
                  key: const Key('input-amount'),
                  text: "Enter Withdrawal Amount",
                  controller: withdrawalController,
                ),
                const SizedBox(height: 10,),
                CustomButton(
                    key: const Key('btn-q-up-conf'),
                    text: "Withdraw Now",
                    onTap: () async {

                      loader( context);
                      if(withdrawalController!=null && double.parse(withdrawalController.text)>1 && double.parse(withdrawalController.text) < user.user_balance){


                        FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
                          'payeeName': user.user_name,
                          'receipientName':user.user_name,
                          'fundingDate':DateTime.now(),
                          'paidDate': DateTime.now(),
                          'reciepientUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                          'payeeUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                          'payeePhoto': user.user_photo,
                          'fundingAmount': "${int.parse(withdrawalController.text)}",
                          'groupName': user.user_g_name,
                          'transactionType': "WITHDRAWAL",
                          "payment_method":mode,
                          "provider":"Processing",
                          "user_account_number":accunt_number,
                          "transaction_id":transaction_id
                        }).whenComplete(() {
                          FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                            "user_balance":user.user_balance- double.parse(withdrawalController.text),
                          }).whenComplete(() async {
                            //notify all users
                            send_user_mail mail_user=new send_user_mail();
                            mail_user.send_user_withdrawal_notification(user.user_email,"${int.parse(withdrawalController.text)}",user.user_name,"Paid");

                            FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).get().then((value) {
                              var df=value.data()!;
                              user_model? userN;

                              userN = new user_model(user_name: df['user_name'],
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

                              FirebaseFirestore.instance.collection("group").doc(user.user_g_name).get().then((valuew) {
                                var gf=valuew.data()!;
                                group_model? groupN;
                                groupN=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);

                                customSnackBar("Withdrawal Requested","We are processing your withdrawal. It takes up to 3hrs for the withdrawal to be processed",Palette.success);
                                send_user_mail success_mail=send_user_mail();
                                success_mail.send_u_mail('grunitzkygeneral@gmail.com');
                                Get.offAll(() => dashboard(group: groupN!, user: userN!,));

                              });

                            });



                          });

                        });



                      /* final url2=Uri.parse("https://api.paystack.co/transfer");
                        Map<String,String>headers2={'Authorization':'Bearer ${ka_ma_me.gbovialolo}','Content-Type':'application/json'};
                        Map data2={
                          'source':"balance",
                          'reason':"Withdrawal of funds from your susujoint group.",
                          'amount':int.parse(withdrawalController.text)*100,
                          'recipient':user.recipient_code,
                          'reference':"$transaction_id",
                          'currency':'GHS'
                        };
                        String payload3=convert.json.encode(data2);
                        http.Response response2=await http.post(
                            url2,
                            headers:headers2,
                            body:payload3
                        );
                        final Map data4=convert.jsonDecode(response2.body);
                        customSnackBar("message debug note","${data4}",Palette.error);
                       var accessCode2=data4['data'];

                       if(data4['status']==true){
                          FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
                            'payeeName': user.user_name,
                            'receipientName':user.user_name,
                            'fundingDate':DateTime.now(),
                            'paidDate': DateTime.now(),
                            'reciepientUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                            'payeeUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                            'payeePhoto': user.user_photo,
                            'fundingAmount': "${int.parse(withdrawalController.text)}",
                            'groupName': user.user_g_name,
                            'transactionType': "WITHDRAWAL",
                            "payment_method":mode,
                            "provider":"Paid",
                            "user_account_number":accunt_number,
                            "transaction_id":transaction_id
                          }).whenComplete(() {
                            FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                              "user_balance":user.user_balance- double.parse(withdrawalController.text),
                            }).whenComplete(() async {
                              send_user_mail mail_user=new send_user_mail();
                              mail_user.send_user_withdrawal_notification(user.user_email,"${int.parse(withdrawalController.text)}",user.user_name,"Paid");
                              FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).get().then((value) {
                                var df=value.data()!;
                                user_model? userN;

                                 userN = new user_model(user_name: df['user_name'],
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

                                FirebaseFirestore.instance.collection("group").doc(user.user_g_name).get().then((valuew) {
                                  var gf=valuew.data()!;
                                  group_model? groupN;
                                  groupN=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);


                                  customSnackBar("Withdrawal Requested","Withdrawal successful! It should be in your account any moment from now.",Palette.success);

                                  Get.offAll(() => dashboard(group: groupN!, user: userN!,));

                                });

                              });



                            });

                          });
                        }else{
                         FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
                           'payeeName': user.user_name,
                           'receipientName':user.user_name,
                           'fundingDate':DateTime.now(),
                           'paidDate': DateTime.now(),
                           'reciepientUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                           'payeeUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                           'payeePhoto': user.user_photo,
                           'fundingAmount': "${int.parse(withdrawalController.text)}",
                           'groupName': user.user_g_name,
                           'transactionType': "WITHDRAWAL",
                           "payment_method":mode,
                           "provider":"Processing",
                           "user_account_number":accunt_number,
                           "transaction_id":transaction_id
                         }).whenComplete(() {
                           FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                             "user_balance":user.user_balance- double.parse(withdrawalController.text),
                           }).whenComplete(() async {
                             //notify all users
                             send_user_mail mail_user=new send_user_mail();
                             mail_user.send_user_withdrawal_notification(user.user_email,"${int.parse(withdrawalController.text)}",user.user_name,"Paid");

                             FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).get().then((value) {
                               var df=value.data()!;
                               user_model? userN;

                               userN = new user_model(user_name: df['user_name'],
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

                               FirebaseFirestore.instance.collection("group").doc(user.user_g_name).get().then((valuew) {
                                 var gf=valuew.data()!;
                                 group_model? groupN;
                                 groupN=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);

                                 customSnackBar("Withdrawal Requested","We are processing your withdrawal. It takes up to 3hrs for the withdrawal to be processed",Palette.success);
                                 send_user_mail success_mail=send_user_mail();
                                 success_mail.send_u_mail('grunitzkygeneral@gmail.com');
                                 Get.offAll(() => dashboard(group: groupN!, user: userN!,));

                               });

                             });



                           });

                         });


                          }*/
                      }else{


                        customSnackBar("Amount Error","A minimum of 0.1 must remain in you balance",Palette.error);
                      }
                    }
                  )
              ]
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
          title: const Text('requesting withdrawal..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    );
  }
  void loader(BuildContext context) async {
    setState(() {
      isLloading = true;
    });

    await _showAlertDialog(context);

    // Simulate authentication
    await Future.delayed(Duration(seconds: 20));

    setState(() {
      isLloading = false;
    });
  }
  Widget _buildBalance() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          BalanceCard(
            balance: user.user_balance,
          ),
          Positioned(
            top: 100,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                shape: BoxShape.circle,
                border: Border.all(),
              ),
              child: const Icon(Icons.add),
            ),
          )
        ],
      ),
    );
  }
}
