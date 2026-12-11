
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class user_model extends Equatable{
  final String user_name;
  final String user_email;
  final String user_phone;
  final String user_country;
  final String user_city;
  final String user_address;
  final String user_sex;
  final String user_photo;
  final double user_asset;
  final double user_balance;
  final String user_g_name;
  final String user_token;
  final DateTime user_r_date;
  final String user_bob;
  final String pp;
  final DateTime user_last_payment_date;
  final String recipient_code;


  const user_model({required this.user_name,required this.user_email,required this.user_phone,required this.user_country,required this.user_city,required this.user_address,required this.user_sex,required this.user_photo,required this.user_asset,required this.user_balance,required this.user_g_name,required this.user_token,required this.user_r_date,required this.user_bob,required this.pp,required this.user_last_payment_date,required this.recipient_code});

  user_model copyWith({
     String? user_name,
    String? user_email,
     String? user_phone,
     String? user_country,
     String? user_city,
     String? user_address,
     String? user_sex,
     String? user_photo,
    double? user_asset,
    double? user_balance,
     String? user_g_name,
     String? user_token,
     DateTime? user_r_date,
    String? user_bob,
    String? pp,
    DateTime? user_last_payment_date,
    String? recipient_code

  }){ return user_model(
      user_name: user_name?? this.user_name,
      user_email: user_email?? this.user_email,
      user_phone: user_phone?? this.user_phone,
      user_country: user_country?? this.user_country,
      user_city: user_city?? this.user_city,
      user_address: user_address?? this.user_address,
      user_sex: user_sex?? this.user_sex,
    user_photo: user_photo?? this.user_photo,
    user_asset: user_asset?? this.user_asset,
    user_balance: user_balance?? this.user_balance,
    user_g_name: user_g_name?? this.user_g_name,
    user_token: user_token?? this.user_token,
    user_r_date: user_r_date?? this.user_r_date,
    user_bob:user_bob?? this.user_bob,
    pp:pp?? this.pp, user_last_payment_date:user_last_payment_date?? this.user_last_payment_date,
      recipient_code:recipient_code??this.recipient_code
  );}
  Map<String,dynamic> toMap() {
    return {
      'user_name': user_name,
      'user_email': user_email,
      'user_phone': user_phone,
      'user_country': user_country,
      'user_city': user_city,
      'user_address': user_address,
      'user_sex': user_sex,
      'user_photo': user_photo,
      'user_asset': user_asset,
      'user_balance': user_balance,
      'user_g_name': user_g_name,
      'user_token': user_token,
      'user_r_date': user_r_date,
      'user_bob': user_bob,
      'pp': pp,
      "user_last_payment_date":user_last_payment_date,
      "recipient_code":recipient_code,

    };
  }
  factory user_model.fromSnapshot(DocumentSnapshot snap){
    return user_model(user_name: snap['user_name'], user_email: snap['user_email'], user_phone: snap['user_phone'], user_country: snap['user_country'], user_city: snap['user_city'], user_address: snap['user_address'], user_sex: snap['user_sex'], user_photo: snap['user_photo'], user_asset: snap['user_asset'], user_balance: snap['user_balance'], user_g_name: snap['user_g_name'], user_token: snap['user_token'], user_r_date: snap['user_r_date'].toDate(),user_bob:snap['user_bob'],pp:snap['pp'],user_last_payment_date:snap['user_last_payment_date'].toDate(),recipient_code:snap['recipient_code']);
  }

  String  toJson()=>json.encode(toMap());
  @override
  bool get stringify=>true;
  List<Object?> get props {
    return[
      user_name,
      user_email,
      user_phone,
      user_country,
      user_city,
      user_address,
      user_sex,
      user_photo,
      user_asset,
      user_balance,
      user_g_name,
      user_token,
      user_r_date,
      user_bob,
      pp,user_last_payment_date,recipient_code
    ];
  }
}