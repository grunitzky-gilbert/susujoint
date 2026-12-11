import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class group_model extends Equatable{
  final String group_name ;
  final String funding_amount ;
  final String funding_duration ;
  final List group_members_uid ;
  final DateTime next_funding_date;
  final String next_funding_reciepient_name;
  final String next_funding_reciepient_uid;
  final String group_admin_name;
  final String group_admin_phone;
  final String group_admin_email;
  final bool group_status;
  final int g_size;
  final List group_members_token ;
  final String groupAdmin_token;
  final int counter;



  const group_model( {required this.counter,required this.group_name,required this.funding_amount,required this.funding_duration,required this.group_members_uid,required this.next_funding_date,required this.next_funding_reciepient_name,required this.next_funding_reciepient_uid,required this.group_admin_name,required this.group_admin_phone,required this.group_admin_email,required this.group_status,required this.g_size,required this.group_members_token,required this.groupAdmin_token});
  group_model copyWith({int? counter,String? group_name ,String? funding_amount ,String? funding_duration ,List? group_members_uid ,DateTime? next_funding_date,String? next_funding_reciepient_name,String? next_funding_reciepient_uid,String? group_admin_name,String? group_admin_phone,String? group_admin_email,bool? group_status,String? avatar,int? g_size,List? group_members_token ,String? groupAdmin_token}){return group_model(counter:counter??this.counter,group_name: group_name?? this.group_name,funding_amount: funding_amount?? this.funding_amount,funding_duration: funding_duration?? this.funding_duration,group_members_uid: group_members_uid?? this.group_members_uid,next_funding_date: next_funding_date?? this.next_funding_date,next_funding_reciepient_name: next_funding_reciepient_name?? this.next_funding_reciepient_name,next_funding_reciepient_uid: next_funding_reciepient_uid?? this.next_funding_reciepient_uid,group_admin_name: group_admin_name?? this.group_admin_name,group_admin_phone: group_admin_phone?? this.group_admin_phone,group_admin_email: group_admin_email?? this.group_admin_email,group_status: group_status?? this.group_status,g_size:g_size?? this.g_size,group_members_token:group_members_token??this.group_members_token,groupAdmin_token:groupAdmin_token??this.groupAdmin_token);}
  Map<String,dynamic> toMap() {
    return {
      'group_name': group_name,
      'funding_amount': funding_amount,
      'funding_duration': funding_duration,
      'group_members_uid': group_members_uid,
      'next_funding_date': next_funding_date,
      'next_funding_reciepient_name': next_funding_reciepient_name,
      'next_funding_reciepient_uid': next_funding_reciepient_uid,
      'group_admin_name': group_admin_name,
      'group_admin_phone': group_admin_phone,
      'group_admin_email': group_admin_email,
      'group_status': group_status,
      'g_size': g_size,
      'group_members_token': group_members_token,
      'groupAdmin_token': groupAdmin_token,
      'counter':counter

    };
  }
  factory group_model.fromSnapshot(DocumentSnapshot snap){
    return group_model(
    group_name: snap['group_name'],
  funding_amount: snap['funding_amount'],
  funding_duration: snap['funding_duration'],
  group_members_uid: snap['group_members_uid'],
  next_funding_date: snap['next_funding_date'].toDate(),
  next_funding_reciepient_name: snap['next_funding_reciepient_name'],
  next_funding_reciepient_uid: snap['next_funding_reciepient_uid'],
  group_admin_name: snap['group_admin_name'],
  group_admin_phone: snap['group_admin_phone'],
  group_admin_email: snap['group_admin_email'],
  group_status: snap['group_status'],
      g_size: snap['g_size'],
      group_members_token: snap['group_members_token'],
      groupAdmin_token: snap['groupAdmin_token'],
      counter: snap['counter']
  );
  }
  String  toJson()=>json.encode(toMap());
  @override
  bool get stringify=>true;
  List<Object?> get props {
    return[
      counter,
    group_name,
    funding_amount,
    funding_duration,
    group_members_uid,
    next_funding_date,
    group_members_uid,
    next_funding_reciepient_name,
    next_funding_reciepient_uid,
    group_admin_name,
    group_admin_phone,
    group_admin_email,
    group_status,g_size,group_members_token,groupAdmin_token

    ];
  }
}