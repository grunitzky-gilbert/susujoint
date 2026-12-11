import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../earning/earning_update.dart';
import '../home/dashboardScreen.dart';
import '../mailer/send_mail.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../theme/palette.dart';
import '../widget/asset_widget.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import '../widget/loading_view.dart';

class xSwapScreen extends StatefulWidget {
 final user_model user;
  const xSwapScreen({super.key,required this.user});

  @override
  State<xSwapScreen> createState() => _xSwapScreenState(user: this.user);
}

class _xSwapScreenState extends State<xSwapScreen> {
  final user_model user;
  _xSwapScreenState({required this.user});
  bool showme=false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title:  Text("SWAP",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
              children: [
                SizedBox(height: 10,),

                assetCard(
                  balance: user.user_asset,
                ),
                SizedBox(height: 10,),
                Divider(thickness: 2,),
                 Padding(
                  padding: const EdgeInsets.symmetric(horizontal:20.0,vertical:5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                       Text("Current Asset "),
                       Text("GHs ${(user.user_asset).roundToDouble()}"),
                     ],),

               ),
                Divider(thickness: 2,),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal:20.0,vertical:5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Swapping Fee  "),
                      (user.user_asset).roundToDouble()>1? Text("GHs ${(user.user_asset*0.05).roundToDouble()}"):Text("GHs 0.0"),
                    ],),

                ),
                Divider(thickness: 2,),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal:20.0,vertical:5.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Payout "),
                      (user.user_asset).roundToDouble()>1? Text("GHs ${(user.user_asset-(user.user_asset*0.05)-0.1).roundToDouble()}"):Text("GHs 0.0"),

                    ],),

                ),

                CustomButton(text: 'SWAP',onTap:(){

                  loader( context);
                  if(user.user_asset>1){

                    if(user.user_asset>(user.user_asset*0.8)){
                      var uuid=Uuid();
                      String transaction_id=uuid.v1();
                      FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                        "user_asset":0.1,
                        "user_balance":(user.user_balance+(user.user_asset-(user.user_asset*0.05)-0.1)).roundToDouble(),
                      }).whenComplete(() async {
                        FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
                          'payeeName': user.user_name,
                          'receipientName': "",
                          'fundingDate':DateTime.now() ,
                          'paidDate': DateTime.now(),
                          'reciepientUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                          'payeeUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                          'payeePhoto': user.user_photo,
                          'fundingAmount': "${(user.user_asset-(user.user_asset*0.05)-0.1).toStringAsFixed(2)}",
                          'groupName': transaction_id,
                          'transactionType': "SWAP",
                          "payment_method":"",
                          "provider":"",
                          "user_account_number":"",
                          "transaction_id":transaction_id
                        });

                        //notify all users
                        send_user_mail mail_user=new send_user_mail();
                        mail_user.send_user_asset_swap_notification(user.user_email,"${(user.user_asset-(user.user_asset*0.05)-0.1).toStringAsFixed(2)}",user.user_name,"${DateTime.now()}","SWAP");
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
                            group_model? groupN;
                            var gf=valuew.data()!;
                            groupN=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);
                            update_out_earning vv=update_out_earning();
                            vv.update_am(user.user_asset*0.05);
                            customSnackBar("Swap successful","asset swapped successfully and now available for withdrawal ",Palette.success);
                            Get.offAll(() => dashboard(group: groupN!, user: userN!,));
                          });
                        });
                      });
                    }else{

                      customSnackBar("Error","Not enough asset",Palette.error);
                    }

                  }else{

                    customSnackBar("Error","asset must be greater than zero",Palette.error);

                  }


                } ,)
              ],
            ),
          ),
        ),

      ),
    );
  }
  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: const Text('swapping please wait ...'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    );
  }
  void loader(BuildContext context) async {
    setState(() {
      showme = true;
    });

    await _showAlertDialog(context);

    // Simulate authentication
    await Future.delayed(Duration(seconds: 20));

    setState(() {
      showme = false;
    });
  }
}

