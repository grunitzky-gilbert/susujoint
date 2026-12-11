import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:susujoints/paymentMethod/verify.dart';
import 'dart:convert' as convert;
import '../constants/kamame.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
class optScreen extends StatefulWidget {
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

  final String user_account_number;
  final String provider;
  final String transaction_id;
  final String display_text;


  const optScreen({super.key, required this.user_name, required this.user_email, required this.user_phone, required this.user_country, required this.user_city, required this.user_address, required this.user_sex, required this.bob,  required this.pp,required this.user_account_number,required this.provider,required this.transaction_id,required this.display_text,required this.user_photo});


  @override
  State<optScreen> createState() => _optScreenState();
}

class _optScreenState extends State<optScreen> {
  final TextEditingController opt=new TextEditingController();
  bool isLoading=false;
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit OTP',style: TextStyle(fontSize: 20,color:Colors.white,fontWeight: FontWeight.bold)),
        elevation: 2.0,
        backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        child:Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
              children: [
                Text("${widget.display_text}"),
                const SizedBox(height: 10,),
                TextFormField(
                  onSaved: (text) {
                    setState(() {
                      opt.text= text!;
                    });
                  },
                  onChanged: (text) {
                    setState(() {
                      opt.text= text!;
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
                  child:const Text('AUTHORIZE'),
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
          title: Text('Verifying..'),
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
    isLoading?_showAlertDialog():"";
    final url=Uri.parse("https://api.paystack.co/charge/submit_otp");
   // final url=Uri.parse("https://api.paystack.co/charge/submit_pin");
    Map<String,String>headers={'Authorization':'Bearer ${ka_ma_me.gbovialolo}','Content-Type':'application/json'};
    Map data={
      'otp':opt.text,
      'reference':widget.transaction_id,
    };
    String payload=convert.json.encode(data);
    http.Response response=await http.post(
      url,
      headers:headers,
        body:payload

    );
    final Map data3=convert.jsonDecode(response.body);
    var accessCode=data3['data'];
    if(data3['status']==true){
      //payment successfull
      customSnackBar("OTP VERIFICATION",data3['message'],Palette.success);
      Get.offAll(() =>  verifyScreen(user_name: widget.user_name, user_email: widget.user_email, user_phone: widget.user_phone, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, bob: widget.user_sex,  pp: widget.pp, user_account_number: widget.user_account_number, provider: widget.provider, transaction_id: widget.transaction_id, display_text: widget.display_text, user_photo: widget.user_photo,));
    }else{
      setState(() {
        isLoading=false;
      });
      customSnackBar("OTP VERIFICATION",data3['message'],Palette.error);

    }


  }
}
