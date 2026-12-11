import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import '../constants/kamame.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'funding_screen.dart';
class f_optScreen extends StatefulWidget {
  final user_model user;
  final  group_model group;
  final  String display_text;
  final  String transaction_id;
  final String provider;
  final String account_number;
  f_optScreen({super.key,required this.user,required this.group,required this.display_text,required this.transaction_id,required this.account_number,required this.provider});

  @override
  State<f_optScreen> createState() => _optScreenState(user: this.user, group: this.group,display_text:this.display_text,transaction_id:this.transaction_id, account_number: this.account_number, provider: this.provider);
}

class _optScreenState extends State<f_optScreen> {
  final user_model user;
  final  group_model group;
  final String display_text;
  final String transaction_id;
  final String provider;
  final String account_number;
  _optScreenState({required this.user,required this.group,required this.display_text,required this.transaction_id,required this.account_number,required this.provider});

  String opt="";
  bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text('SUBMIT OTP',style: TextStyle(fontSize: 20,color:Colors.white,fontWeight: FontWeight.bold)),
        elevation: 2.0,
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body:   SingleChildScrollView(
        child:Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,

            child: Column(
              children: [
                Text("${widget.display_text} and click verify to proceed"),
                const SizedBox(height: 10,),
                TextFormField(
                  onChanged: (text) {
                    setState(() {
                      opt= text!;
                    });
                  },
                  decoration: InputDecoration(
                    labelText: 'Enter OTP Code',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10,),
                ElevatedButton(
                  style:ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                  onPressed: () {
                    //VERIFY OPT
                    setState(() {
                      isLoading=true;
                    });
                    opt_verification( context);
                  },
                  child:const Text('SUBMIT'),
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
        return AlertDialog( // <-- SEE HERE
          title: Text('verifying..'),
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
  opt_verification(BuildContext context) async{
    isLoading?_showAlertDialog():null;
    final url=Uri.parse("https://api.paystack.co/charge/submit_otp");
    // final url=Uri.parse("https://api.paystack.co/charge/submit_pin");
    Map<String,String>headers={'Authorization':'Bearer ${ka_ma_me.gbovialolo}','Content-Type':'application/json'};
    Map data={
      'otp':opt,
      'reference':widget.transaction_id,
    };
    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        url,
        headers:headers,
        body:payload

    );
    final Map data3=convert.jsonDecode(response.body);
    setState(() {
      var accessCode=data3['data'];
      if(data3['status']==true){
        //payment successfull
        customSnackBar("OTP VERIFICATION",data3['message'],Palette.success);

        Get.offAll(() =>  fundingScreen(user: user, group: group, display_text: data3['message'], transaction_id: widget.transaction_id, account_number: account_number, provider: provider,));

      }else{
        setState(() {
          isLoading=false;
        });
        customSnackBar("OTP VERIFICATION",data3['message'],Palette.error);

      }

    });

  }
}
