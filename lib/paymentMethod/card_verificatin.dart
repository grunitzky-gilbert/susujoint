import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'dart:io';
import '../constants/kamame.dart';
import '../earning/earning_update.dart';
import '../mailer/send_mail.dart';
import '../mailer/send_mail.dart';
import '../model/model.dart';
import '../services/storage_service.dart';
import '../theme/palette.dart';
import '../user_authentication/loginScreen.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:firebase_analytics/firebase_analytics.dart';

class cardverifyScreen extends StatefulWidget {
  final String user_name;
  final String user_email;
  final String user_phone;
  final String user_country;
  final String user_city;
  final String user_address;
  final String user_sex;
  final String bob;
  final String pp;
  final String transaction_id;
  final String user_photo;

  const cardverifyScreen(
      {super.key,
      required this.user_name,
      required this.user_email,
      required this.user_phone,
      required this.user_country,
      required this.user_city,
      required this.user_address,
      required this.user_sex,
      required this.bob,
      required this.pp,
      required this.transaction_id,
      required this.user_photo});
  @override
  State<cardverifyScreen> createState() => _cardverifyScreenState();
}

class _cardverifyScreenState extends State<cardverifyScreen> {
  bool show_dialog = false;
  FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  var fcmToken = "";
  static final facebookAppEvents = FacebookAppEvents();
  Future<String> get_token() async {
    String? fcmToken2;
    if (!kIsWeb) {
      fcmToken2 = await firebaseMessaging.getToken();
    } else {
      fcmToken = (await firebaseMessaging.getToken(
          vapidKey: 'dQnygQMNXtGAJaEXXg4djHCMttwRvl5-E8c66GUi04o'))!;
    }
    return fcmToken2!;
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text("Account Activation"),
        ),
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(
            left: kIsWeb ? size.width * 0.1 : 0,
            right: kIsWeb ? size.width * 0.1 : 0),
        child: Container(
          width: kIsWeb ? size.width * 0.8 : size.width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(
                  height: 10,
                ),
                const Text(
                    "Click on Verify button to verify payment of account activation fee to proceed"),
                const SizedBox(
                  height: 10,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple),
                  onPressed: () {
                    //verify transaction below

                    setState(() {
                      show_dialog = true;
                    });
                    Account_valiadation();
                  },
                  child: const Text('Verify'),
                )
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
        return AlertDialog(
          // <-- SEE HERE
          title: Text('loading..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    );
  }

  void loader(BuildContext context) async {
    setState(() {
      show_dialog = true;
    });

    await _showAlertDialog(context);

    // Simulate authentication
    await Future.delayed(Duration(seconds: 20));

    setState(() {
      show_dialog = false;
    });
  }

  Account_valiadation() async {
    loader(context);
    final url = Uri.parse(
        "https://api.paystack.co/transaction/verify/${widget.transaction_id}");
    Map<String, String> headers = {
      'Authorization': 'Bearer ${ka_ma_me.gbovialolo}',
      'Content-Type': 'application/json'
    };
    http.Response response = await http.get(
      url,
      headers: headers,
    );
    /*if(!kIsWeb){
      setState(()  {
        fcmToken =  "${firebaseMessaging.getToken()}";
      });
    }else{
      setState(()  {
        fcmToken =  "${firebaseMessaging.getToken(vapidKey:'dQnygQMNXtGAJaEXXg4djHCMttwRvl5-E8c66GUi04o')}";
      });
    } */
    final Map data3 = convert.jsonDecode(response.body);
    StorageService storage = StorageService();
    var accessCode40 = data3['data'];
    print("${accessCode40} ");
    var accessCode = accessCode40['authorization'];
    if (accessCode40['status'] == "success") {
      //payment successfull
      UserCredential user2 = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
              email: widget.user_email, password: widget.pp);
      if (user2 != null) {
        //creating transfer_reciepent
        final url2 = Uri.parse("https://api.paystack.co/transferrecipient");
        Map<String, String> headers2 = {
          'Authorization': 'Bearer ${ka_ma_me.gbovialolo}',
          'Content-Type': 'application/json'
        };
        Map data2 = {
          'type': "authorization",
          'name': widget.user_name,
          'email': widget.user_email,
          'authorization_code': accessCode['authorization_code'],
        };
        String payload3 = convert.json.encode(data2);
        http.Response response2 =
            await http.post(url2, headers: headers2, body: payload3);
        final Map data4 = convert.jsonDecode(response2.body);
        var accessCode2 = data4['data'];
        FirebaseFirestore.instance
            .collection("users")
            .doc(FirebaseAuth.instance.currentUser!.uid.toString())
            .update({
          'user_last_payment_date': DateTime.now(),
          'recipient_code': accessCode2['recipient_code']
        }).whenComplete(() {
          //add payment method
          //add user to valid users list
          FirebaseFirestore.instance
              .collection("Valid_users")
              .doc(FirebaseAuth.instance.currentUser!.uid.toString())
              .set({
            "uid": FirebaseAuth.instance.currentUser!.uid.toString(),
          }).whenComplete(() {
            FirebaseFirestore.instance
                .collection("user_payment_method")
                .doc(FirebaseAuth.instance.currentUser!.uid.toString())
                .set({
              "payment_method": "card",
              "user_card": card_model(
                  cardNumber: accessCode['authorization_code'],
                  expiryDate: '',
                  cardHolderName: '',
                  cvvCode: '')
            }).whenComplete(() async {
              //SEND WELCOME EMAIL
              update_out_earning vv = update_out_earning();
              vv.update_am(5.0);
              FirebaseFirestore.instance
                  .collection("funding")
                  .doc(widget.transaction_id)
                  .set({
                'payeeName': widget.user_name,
                'receipientName': "",
                'fundingDate': DateTime.now(),
                'paidDate': DateTime.now(),
                'reciepientUid': "SUSUJOINT",
                'payeeUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                'payeePhoto': widget.user_photo,
                'fundingAmount': "5",
                'groupName': "SUSUJOINT",
                'transactionType': "ACTIVATION",
                "payment_method": "Card",
                "provider": "Card",
                "user_account_number": accessCode2['recipient_code'],
                "transaction_id": widget.transaction_id
              });
              send_user_mail success_mail = send_user_mail();
              success_mail.send_u_mail(
                  FirebaseAuth.instance.currentUser!.email.toString());
              await analytics.logPurchase(
                currency: 'GHS',
                value: 5.0,
                transactionId: widget.transaction_id,
                items: [
                  AnalyticsEventItem(
                      itemId: "Registration",
                      itemName: widget.user_name,
                      price: 5.0)
                ],
              );
              Get.offAll(() => loginScreen());
            });
          });
        });
      } else {
        customSnackBar("Account creation failed", "Click verify to try again",
            Palette.error);
      }
    } else {
      customSnackBar("Account activation",
          "Payment for account activation failed. Try again", Palette.error);
    }
  }
}
