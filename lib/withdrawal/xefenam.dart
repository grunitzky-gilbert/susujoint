import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../mailer/send_mail.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'dart:convert' as convert;

class xefenamScren extends StatefulWidget {

  xefenamScren({super.key,});
  @override
  State<xefenamScren> createState() => _xefenamScrenState();
}

class _xefenamScrenState extends State<xefenamScren> {
  _xefenamScrenState();

  List amewo_si_ma_he_fe_nawo=[];

  @override
  void initState() {

    FirebaseFirestore.instance.collection('funding').where('provider',isEqualTo:'Processing').get().then((value) {
      value.docs.forEach((element) {
        amewo_si_ma_he_fe_nawo.add(element);
      });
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
        title:  Text("PAPI",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body:ListView.builder(
        itemCount: amewo_si_ma_he_fe_nawo.length,
        itemBuilder: (context, idx) {
          return GestureDetector(
            onTap: (){
              FirebaseFirestore.instance.collection("funding").doc(amewo_si_ma_he_fe_nawo[idx]['transaction_id']).update({'provider':'Paid'});
              FirebaseFirestore.instance.collection("users").doc(amewo_si_ma_he_fe_nawo[idx]['reciepientUid']).get().then((value) {
                var df = value.data()!;
                send_user_mail mail_user=new send_user_mail();
                mail_user.send_user_withdrawal_notification(df['user_email'],"${amewo_si_ma_he_fe_nawo[idx]['fundingAmount']}",df['user_name'],"Paid");
                customSnackBar("Paid ","Payment successful",Palette.success);

              });
            },
            child: Padding(padding: const EdgeInsets.all(8.0),
              child:Column(
                children:[
                  Text('Account : ${amewo_si_ma_he_fe_nawo[idx]['accunt_number']}'),
                  Text('Method : ${amewo_si_ma_he_fe_nawo[idx]['payment_method']}'),
                  Text('transaction : ${amewo_si_ma_he_fe_nawo[idx]['transaction_id']}'),
                  Text('Amount : ${amewo_si_ma_he_fe_nawo[idx]['fundingAmount']}'),
                  const Text('TAP TO INDICATE PAY'),

                ]
              )

            ),
          );

        },
      ),
    );
  }
  Future<void> _showAlertDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: const Text('Fe xexe..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    ).then((_) {
      if (!isLloading) {
        Navigator.of(context).pop();
      }
    });
  }

}
