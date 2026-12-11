import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../paymentMethod/choosePayment.dart';
import '../widget/custom_button.dart';

class PaymentScreenN extends StatelessWidget {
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


  const PaymentScreenN({super.key, required this.user_name, required this.user_email, required this.user_phone, required this.user_country, required this.user_city, required this.user_address, required this.user_sex, required this.bob,  required this.pp, required this.user_photo});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Account Activation"),
        backgroundColor:  Colors.deepPurple,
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
                Center(
                  child: Text(
                    'Pay GHS5.0 account activation fee to proceed.',
                  ),
                ),
                SizedBox(height: 10,),
                CustomButton(
                  onTap:(){
                    Get.offAll(() =>  setPayment(user_name: user_name, user_email: user_email, user_phone: user_phone, user_country:user_country, user_city: user_city, user_address: user_address, user_sex: user_sex, bob: bob,pp:pp, user_photo: user_photo,));
                    } ,
                  text: 'Pay Now',
                ),


              ],
            ),
          ),
        ),
      ),
    );
  }

  void choosePaymentMethod(BuildContext context) {


  }
}