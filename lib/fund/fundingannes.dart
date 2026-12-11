import 'dart:convert' as convert;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as https;
import 'package:intl/intl.dart';
import 'package:susujoints/fund/paystackHtml.dart';
import '../home/dashboardScreen.dart';
import '../model/model.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'cc_screen.dart';
import '../constants/kamame.dart';

class f_card_method extends StatefulWidget {
  final user_model user;
  final group_model group;
  final double amount;
  final String display_text;
  final String reference;
  final String access_code;
  f_card_method(
      {super.key,
      required this.user,
      required this.group,
      required this.display_text,
      required this.reference,
      required this.amount,
      required this.access_code});
  @override
  State<f_card_method> createState() => _card_methodState(
      user: this.user,
      group: this.group,
      display_text: this.display_text,
      reference: this.reference,
      amount: this.amount,
      access_code: this.access_code);
}

class _card_methodState extends State<f_card_method> {
  final user_model user;
  final group_model group;
  final String display_text;
  final String reference;
  final double amount;
  final String access_code;
  _card_methodState(
      {required this.user,
      required this.group,
      required this.display_text,
      required this.reference,
      required this.amount,
      required this.access_code});
  bool isLoading = false;
  OutlineInputBorder? border;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  var publicKey = "${ka_ma_me.pilolo}";
  bool show_dialog = false;

  @override
  void initState() {
    border = OutlineInputBorder(
      borderSide: BorderSide(
        color: Colors.grey.withOpacity(0.7),
        width: 2.0,
      ),
    );

    //_chargeCard(access_code);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text("Funding"),
        ),
        backgroundColor: Colors.deepPurple,
        automaticallyImplyLeading: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
              left: kIsWeb ? size.width * 0.1 : 0,
              right: kIsWeb ? size.width * 0.1 : 0),
          child: Container(
            width: kIsWeb ? size.width * 0.8 : size.width,
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                Text("Click on next button below to finalize funding.."),
                const SizedBox(
                  height: 10,
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple),
                  onPressed: () async {
                    //verify transaction below
                    setState(() {
                      isLoading = true;
                    });
                    final url = Uri.parse("https://api.paystack.co/charge");
                    var newprice = 5.0 * 100;
                    Map<String, String> headers = {
                      'Authorization': 'Bearer ${ka_ma_me.gbovialolo}',
                      'Content-Type': 'application/json'
                    };
                    Map data = {
                      'amount': amount * 100,
                      'email': user.user_email,
                      'reference': reference,
                      "authorization_code": access_code
                    };
                    String payload = convert.json.encode(data);
                    https.Response response =
                        await https.post(url, headers: headers, body: payload);
                    final Map data3 = convert.jsonDecode(response.body);
                    if (data3['data']['status'] == true ||
                        data3['data']['verify'] == true) {
                      Get.offAll(() => WebViewScreen(
                            user: user,
                            group: group,
                            reference: reference,
                            amount: amount,
                            accessCode: access_code,
                            checkoutUrl: data3['data']['authorization_url'],
                          ));
                    }
                  },
                  child: const Text('NEXT'),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showAlertDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          // <-- SEE HERE
          title: Text('Funding please wait..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    ).then((_) {
      if (!isLoading) {
        Navigator.of(context).pop();
      }
    });
  }
}
