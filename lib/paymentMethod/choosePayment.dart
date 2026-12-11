import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/paymentMethod/credit_card.dart';
import 'package:susujoints/paymentMethod/opt.dart';
import 'package:susujoints/paymentMethod/paystackWebViewScreen.dart';
import 'package:susujoints/paymentMethod/pin.dart';
import 'package:susujoints/paymentMethod/verify.dart';
import '../constants/kamame.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'package:uuid/uuid.dart';

class setPayment extends StatefulWidget {
  final String user_name;
  final String user_email;
  final String user_phone;
  final String user_country;
  final String user_city;
  final String user_address;
  final String user_sex;
  final String bob;
  final String pp;
  final String user_photo;

  const setPayment(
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
      required this.user_photo});

  @override
  State<setPayment> createState() => _setPaymentState();
}

class _setPaymentState extends State<setPayment> {
  String radioValue = "";
  String account_n = "";
  String accessCodes = "";
  bool show_dialog = false;
  String ttr = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var uuid = Uuid();
    setState(() {
      ttr = uuid.v1();
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Center(
          child: Text("Choose Payment Method"),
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
            child: Column(children: <Widget>[
              const SizedBox(
                height: 10,
              ),
              Text(
                  'ACCOUNT ACTIVATION FEE OF GHS 5.0 WILL BE INITIATED TO ACTIVATE YOUR ACCOUNT'),
              const SizedBox(
                height: 10,
              ),
              ListTile(
                title: Text("CREDIT CARD"),
                trailing: Image.asset('assets/images/card.jpg',
                    height: 40, width: 40),
                leading: Radio(
                    value: "CREDIT CARD",
                    groupValue: radioValue,
                    onChanged: (v) {
                      setState(() {
                        radioValue = "CREDIT CARD";
                        show_dialog = true;
                      });
                      show_dialog ? _showAlertDialog(context) : "";
                      _fetchAccessCodefromServer(context, ttr);
                    }),
              ),
              /* ListTile(
                    title:const Text("CRYPTOCURRENCY"),
                    leading: Radio(value: "CRYPTOCURRENCY", groupValue: radioValue,
                        onChanged:(v){
                          setState(() {
                            radioValue="CRYPTOCURRENCY";
                          });
                        }
                    ),
                  ),*/
              ListTile(
                  title: const Text("MTN MOBILE MONEY (Ghanaians only)"),
                  trailing: Image.asset('assets/images/mtn.png',
                      height: 40, width: 40),
                  leading: Radio(
                      value: "MTN MOBILE MONEY",
                      groupValue: radioValue,
                      onChanged: (v) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            TextEditingController _textFieldController =
                                TextEditingController();
                            return AlertDialog(
                              title: Text('Account Number'),
                              content: TextField(
                                controller: _textFieldController,
                                decoration: InputDecoration(
                                    hintText: "MTN MOBILE MONEY NUMBER"),
                              ),
                              actions: <Widget>[
                                TextButton(
                                  child: Text(
                                    'Cancel',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateProperty.all<Color>(Colors
                                            .deepPurple), // Background color
                                  ),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                                TextButton(
                                  child: Text(
                                    'OK',
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateProperty.all<Color>(Colors
                                            .deepPurple), // Background color
                                  ),
                                  onPressed: () {
                                    if (_textFieldController.text
                                            .toString()
                                            .length ==
                                        10) {
                                      setState(() {
                                        radioValue = "mtn";
                                        account_n = _textFieldController.text;
                                        show_dialog = true;
                                      });

                                      //print('Entered Text: $enteredText');
                                      Navigator.pop(context);
                                      show_dialog
                                          ? _showAlertDialog(context)
                                          : "";
                                      activate_account(
                                          context, ttr, account_n, radioValue);
                                    } else {
                                      setState(() {
                                        show_dialog = false;
                                      });
                                      customSnackBar(
                                          "Account Number Error",
                                          "Please provide a valid mobile account number excluding your country code",
                                          Palette.error);
                                    }
                                  },
                                ),
                              ],
                            );
                          },
                        );
                      })),
              ListTile(
                title: const Text("TELECEL (Ghanaians only)"),
                trailing: Image.asset('assets/images/vodafone.png',
                    height: 40, width: 40),
                leading: Radio(
                    value: "TELECEL",
                    groupValue: radioValue,
                    onChanged: (v) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          TextEditingController _textFieldController =
                              TextEditingController();
                          return AlertDialog(
                            title: Text('Account Number'),
                            content: TextField(
                              controller: _textFieldController,
                              decoration:
                                  InputDecoration(hintText: "TELECEL NUMBER"),
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              TextButton(
                                child: Text(
                                  'OK',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  if (_textFieldController.text
                                          .toString()
                                          .length ==
                                      10) {
                                    setState(() {
                                      radioValue = "vod";
                                      account_n = _textFieldController.text;
                                      show_dialog = true;
                                    });
                                    //print('Entered Text: $enteredText');
                                    Navigator.pop(context);
                                    show_dialog
                                        ? _showAlertDialog(context)
                                        : "";
                                    activate_account(
                                        context, ttr, account_n, radioValue);
                                  } else {
                                    customSnackBar(
                                        "Account Number Error",
                                        "Please provide a valid mobile account number excluding your country code",
                                        Palette.error);
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      );
                    }),
              ),
              ListTile(
                title: const Text("TIGO CASH (Ghanaians only)"),
                trailing: Image.asset('assets/images/tigo.jpg',
                    height: 40, width: 40),
                leading: Radio(
                    value: "TIGO CASH",
                    groupValue: radioValue,
                    onChanged: (v) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          TextEditingController _textFieldController =
                              TextEditingController();
                          return AlertDialog(
                            title: Text('Account Number'),
                            content: TextField(
                              controller: _textFieldController,
                              decoration:
                                  InputDecoration(hintText: "TIGO CASH NUMBER"),
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              TextButton(
                                child: Text(
                                  'OK',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  if (_textFieldController.text
                                          .toString()
                                          .length ==
                                      10) {
                                    setState(() {
                                      radioValue = "tgo";
                                      account_n = _textFieldController.text;
                                      show_dialog = true;
                                    });
                                    //print('Entered Text: $enteredText');

                                    Navigator.pop(context);
                                    show_dialog
                                        ? _showAlertDialog(context)
                                        : "";
                                    activate_account(
                                        context, ttr, account_n, radioValue);
                                  } else {
                                    customSnackBar(
                                        "Account Number Error",
                                        "Please provide a valid mobile account number excluding your country code",
                                        Palette.error);
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      );
                    }),
              ),
              ListTile(
                title: const Text("AIRTEL CASH (Ghanaians only)"),
                trailing: Image.asset('assets/images/airtel.png',
                    height: 40, width: 40),
                leading: Radio(
                    value: "AIRTEL CASH",
                    groupValue: radioValue,
                    onChanged: (v) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          TextEditingController _textFieldController =
                              TextEditingController();
                          return AlertDialog(
                            title: Text('Account Number'),
                            content: TextField(
                              controller: _textFieldController,
                              decoration: InputDecoration(
                                  hintText: "AIRTEL CASH NUMBER"),
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              TextButton(
                                child: Text(
                                  'OK',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  if (_textFieldController.text
                                          .toString()
                                          .length ==
                                      10) {
                                    setState(() {
                                      radioValue = "tgo";
                                      account_n = _textFieldController.text;
                                      show_dialog = true;
                                    });

                                    //print('Entered Text: $enteredText');
                                    Navigator.pop(context);
                                    show_dialog
                                        ? _showAlertDialog(context)
                                        : "";
                                    activate_account(
                                        context, ttr, account_n, radioValue);
                                  } else {
                                    customSnackBar(
                                        "Account Number Error",
                                        "Please provide a valid mobile account number excluding your country code",
                                        Palette.error);
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      );
                    }),
              ),
              ListTile(
                title: const Text("M-PESA (Foreigners only)"),
                trailing: Image.asset('assets/images/mpesa.png',
                    height: 40, width: 40),
                leading: Radio(
                    value: "M-PESA",
                    groupValue: radioValue,
                    onChanged: (v) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          TextEditingController _textFieldController =
                              TextEditingController();
                          return AlertDialog(
                            title: Text('Account Number(include country code)'),
                            content: TextField(
                              controller: _textFieldController,
                              decoration:
                                  InputDecoration(hintText: "M-PESA NUMBER"),
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                              TextButton(
                                child: Text(
                                  'OK',
                                  style: TextStyle(color: Colors.white),
                                ),
                                style: ButtonStyle(
                                  backgroundColor:
                                      MaterialStateProperty.all<Color>(Colors
                                          .deepPurple), // Background color
                                ),
                                onPressed: () {
                                  if (_textFieldController.text
                                          .toString()
                                          .length >=
                                      9) {
                                    setState(() {
                                      radioValue = "mpesa";
                                      account_n = _textFieldController.text;
                                      show_dialog = true;
                                    });
                                    //print('Entered Text: $enteredText');
                                    Navigator.pop(context);
                                    show_dialog
                                        ? _showAlertDialog(context)
                                        : null;
                                    activate_account(
                                        context, ttr, account_n, radioValue);
                                  } else {
                                    customSnackBar(
                                        "Account Number Error",
                                        "Please provide a valid mobile account number including your country code",
                                        Palette.error);
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      );
                    }),
              ),
            ]),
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
    ).then((_) {
      if (!show_dialog) {
        Navigator.of(context).pop();
      }
    });
  }

  //paystack

  activate_account(BuildContext context, String ref, String account_number,
      String provider) async {
    final url = Uri.parse("https://api.paystack.co/charge");
    var newprice = 5.0 * 100;
    Map<String, String> headers = {
      'Authorization': 'Bearer ${ka_ma_me.gbovialolo}',
      'Content-Type': 'application/json'
    };
    Map data = {
      'amount': newprice,
      'email': widget.user_email,
      'currency': 'GHS',
      'reference': ref,
      "mobile_money": {"phone": account_number, "provider": provider}
    };
    String payload = convert.json.encode(data);
    http.Response response =
        await http.post(url, headers: headers, body: payload);
    final Map data3 = convert.jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      setState(() {
        var accessCode = data3['data'];
        var display = accessCode['display_text'];
        if (accessCode['status'] == 'pay_offline') {
          //verify transaction screen
          Get.offAll(() => verifyScreen(
                user_name: widget.user_name,
                user_email: widget.user_email,
                user_phone: widget.user_phone,
                user_country: widget.user_country,
                user_city: widget.user_city,
                user_address: widget.user_address,
                user_sex: widget.user_sex,
                bob: widget.user_sex,
                pp: widget.pp,
                user_account_number: account_number,
                provider: provider,
                transaction_id: ref,
                display_text: display,
                user_photo: widget.user_photo,
              ));
        }
        if (accessCode['status'] == 'send_otp') {
          //opt screen
          Get.offAll(() => optScreen(
                user_name: widget.user_name,
                user_email: widget.user_email,
                user_phone: widget.user_phone,
                user_country: widget.user_country,
                user_city: widget.user_city,
                user_address: widget.user_address,
                user_sex: widget.user_sex,
                bob: widget.user_sex,
                pp: widget.pp,
                user_account_number: account_number,
                provider: provider,
                transaction_id: ref,
                display_text: display,
                user_photo: widget.user_photo,
              ));
        }
        if (accessCode['status'] == 'send_pin') {
          Get.offAll(() => pinScreen(
                user_name: widget.user_name,
                user_email: widget.user_email,
                user_phone: widget.user_phone,
                user_country: widget.user_country,
                user_city: widget.user_city,
                user_address: widget.user_address,
                user_sex: widget.user_sex,
                bob: widget.user_sex,
                pp: widget.pp,
                user_account_number: account_number,
                provider: provider,
                transaction_id: ref,
                display_text: display,
                user_photo: widget.user_photo,
              ));
        }
        if (accessCode['status'] == 'send_birthday') {
          //bob
        }
        if (accessCode['status'] != 'pay_offline' &&
            accessCode['status'] != 'send_otp' &&
            accessCode['status'] != 'send_pin' &&
            accessCode['status'] != 'send_birthday') {
          show_dialog = false;
          customSnackBar("Error", "Please try again", Palette.error);
        }
      });
    } else {
      setState(() {
        show_dialog = false;
      });
      customSnackBar("Error", "Please try again", Palette.error);
    }
  }

  void _fetchAccessCodefromServer(BuildContext context, String ref) async {
    final url = Uri.parse("https://api.paystack.co/transaction/initialize");
    var newprice = 5.0 * 100;

    Map<String, String> headers = {
      'Authorization': 'Bearer ${ka_ma_me.gbovialolo}',
      'Content-Type': 'application/json'
    };
    Map data = {
      'amount': newprice,
      'email': widget.user_email,
      'currency': 'GHS',
      'reference': ref
    };
    String payload = convert.json.encode(data);
    http.Response response =
        await http.post(url, headers: headers, body: payload);
    if (response.statusCode == 200 || response.statusCode == 201) {
      final Map data3 = convert.jsonDecode(response.body);
      setState(() {
        var accessCode = data3['data'];
        accessCodes = accessCode['access_code'];
      });
      Get.offAll(() => PaystackWebViewScreen(
            user_name: widget.user_name,
            user_email: widget.user_email,
            user_phone: widget.user_phone,
            user_country: widget.user_country,
            user_city: widget.user_city,
            user_address: widget.user_address,
            user_sex: widget.user_sex,
            bob: widget.bob,
            pp: widget.pp,
            accessCode: accessCodes,
            reference: ref,
            user_photo: widget.user_photo,
             checkoutUrl: data3['data']['authorization_url'],
              amount: newprice,
          ));
    } else {
      setState(() {
        show_dialog = false;
      });
      customSnackBar("Error", "Please try again", Palette.error);
    }
  }


}
