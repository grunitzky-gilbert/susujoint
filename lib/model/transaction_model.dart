import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class transaction_model extends Equatable{

  final String payeeName;
  final String receipientName;
  final DateTime fundingDate;
  final DateTime paidDate;
  final String reciepientUid;
  final String payeeUid;
  final String payeePhoto;
  final String fundingAmount;
  final String groupName;
  final String transactionType;

  final String payment_method;
  final String provider;
  final String user_account_number;
  final String transaction_id;

  const transaction_model({required this.payeeName,required this.receipientName,required this.fundingDate,required this.paidDate,required this.reciepientUid,required this.payeeUid,required this.payeePhoto,required this.fundingAmount,required this.groupName,required this.transactionType,required this.payment_method,required this.provider,required this.user_account_number,required this.transaction_id});
  transaction_model copyWith({String? payeeName ,String? receipientName ,DateTime? fundingDate ,DateTime? paidDate ,String? reciepientUid, String? payeeUid,String? payeePhoto,String? fundingAmount,String? groupName,String? transactionType,String? payment_method,String? provider,String? user_account_number,String? transaction_id}){return transaction_model(payeeName: payeeName?? this.payeeName, receipientName: receipientName?? this.receipientName, fundingDate: fundingDate?? this.fundingDate, paidDate: paidDate?? this.paidDate, reciepientUid: reciepientUid?? this.reciepientUid, payeeUid: payeeUid?? this.payeeUid, payeePhoto: payeePhoto?? this.payeePhoto, fundingAmount: fundingAmount?? this.fundingAmount, groupName: groupName?? this.groupName, transactionType: transactionType?? this.transactionType,payment_method:payment_method?? this.payment_method, provider:provider?? this.provider, user_account_number: user_account_number?? this.user_account_number, transaction_id: transaction_id?? this.transaction_id,);}
  Map<String,dynamic> toMap() {
    return {
      'payeeName': payeeName,
      'receipientName': receipientName,
      'fundingDate': fundingDate,
      'paidDate': paidDate,
      'reciepientUid': reciepientUid,
      'payeeUid': payeeUid,
      'payeePhoto': payeePhoto,
      'fundingAmount': fundingAmount,
      'groupName': groupName,
      'transactionType': transactionType,
      'payment_method': payment_method,
      'provider': provider,
      'user_account_number': user_account_number,
      'transaction_id': transaction_id,
    };
  }
  factory transaction_model.fromSnapshot(DocumentSnapshot snap){
    return transaction_model(
      payeeName: snap['payeeName'],
      receipientName: snap['receipientName'],
      fundingDate: snap['fundingDate'].toDate(),
      paidDate: snap['paidDate'].toDate(),
      reciepientUid: snap['reciepientUid'],
      payeeUid: snap['payeeUid'],
      payeePhoto: snap['payeePhoto'],
      fundingAmount: snap['fundingAmount'],
      groupName: snap['groupName'],
      transactionType: snap['transactionType'],
      payment_method: snap['payment_method'],
      provider: snap['provider'],
      user_account_number: snap['user_account_number'],
      transaction_id: snap['transaction_id'],
    );
  }
  String  toJson()=>json.encode(toMap());
  @override
  bool get stringify=>true;
  List<Object?> get props {
    return[
      payeeName,
      receipientName,
      fundingDate,
      paidDate,
      reciepientUid,
      payeeUid,
      payeePhoto,
      fundingAmount,
      groupName,
      transactionType,payment_method,provider,user_account_number,user_account_number,transaction_id
      
    ];
  }
}