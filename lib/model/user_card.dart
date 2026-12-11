
import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class card_model extends Equatable{
  final String cardNumber ;
  final String expiryDate ;
  final String cardHolderName ;
  final String cvvCode ;


  const card_model({required this.cardNumber,required this.expiryDate,required this.cardHolderName,required this.cvvCode});

  card_model copyWith({
    String? cardNumber,
    String? expiryDate,
    String? cardHolderName,
    String? cvvCode,

  }){ return card_model(
    cardNumber: cardNumber?? this.cardNumber,
    expiryDate: expiryDate?? this.expiryDate,
    cardHolderName: cardHolderName?? this.cardHolderName,
    cvvCode: cvvCode?? this.cvvCode,
  );}
  Map<String,dynamic> toMap() {
    return {
      'cardNumber': cardNumber,
      'expiryDate': expiryDate,
      'cardHolderName': cardHolderName,
      'cvvCode': cvvCode,
    };
  }
  factory card_model.fromSnapshot(DocumentSnapshot snap){
    return card_model(cardNumber: snap['cardNumber'], expiryDate: snap['expiryDate'], cardHolderName: snap['cardHolderName'], cvvCode: snap['cvvCode']);
  }
  String  toJson()=>json.encode(toMap());
  @override
  bool get stringify=>true;
  List<Object?> get props {
    return[
      cardNumber,
      expiryDate,
      cardHolderName,
      cvvCode,

    ];
  }
}