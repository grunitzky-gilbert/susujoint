import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;

class send_user_mail{

  send_u_mail(String email) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>notification_headers={'Authorization':'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'};
    Map notification_data={
      "message": {
        "to": {"email":email},
        "template": "N2W6JANX1Y47HPQF87VZT8FJCA8A",
        "data": {}
      }
    };
    String payload4=convert.json.encode(notification_data);

    http.Response responsew=await http.post(
        notification_end_point_url,
        headers:notification_headers,
        body:payload4
    );

  }

  //app update
  send_user_app_update_notification(String email) async{
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'};
    Map data={
      "message": {
        "to": {"email":email},
        "template": "NATGC46TYG4N21MQHAVHM93G9ZB7",
        "data": {}
      }
    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }

  //withdrawal notification
  send_user_withdrawal_notification(String email,String amount,String name,String status) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "7CQ6VAT9ZP4SD1KXJK44M2Q4VNGQ",
        "data": {"amount":amount,"name":name,"status":status}
      }
    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }



  //funding set
  send_user_funding_receive_notification(String email,String amount,String name,String date,String next_date) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "7CQ6VAT9ZP4SD1KXJK44M2Q4VNGQ",
        "data": {"name":name,"amount":amount,"date":date,"next_date":next_date}
      }
    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }

  //funding received
  send_user_setfunding_receive_notification(String email,String amount,String name,String date,String senderName) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "SK2Y8CVRCRM1CEPBH5DEFV2NG332",
        "data": {"name":name,"amount":amount,"date":date,"senderName":senderName,"type":"Funding"}
      }

    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }

  //asset swapped
  send_user_asset_swap_notification(String email,String amount,String name,String date,String type) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "NJ7CBV10RP4S52QGQ9RHZZ94FVPS",
        "data": {"name":name,"amount":amount,"date":date,"type":type}
      }
    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }


  //daily motivation

  send_user_daily_motivation_notification(String email,String data2) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "FN4Q41ABS14PVWJ2K89WMV1S6GHD",
        "data": {"data":data2}
      }
    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }

  //group request

  send_user_group_request_notification(String email) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "0NEHTWXS9X4EWYP7G9DHFKR85HKP",
        "data": {}
      }
    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }
  //group request approve

  send_user_group_request_approval_notification(String email) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "8P318RR09Z4T5SQDFKF9H9T39AGJ",
        "data": {}
      }
    };

    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }


  //message notification
  message_notification(List email) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "H3VZVBJS7M4W8TM1BQSXEM5ADXJ1",
        "data": {}
      }
    };
    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }
  //message notification
  friendRequest_notification(String email) async {
    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization': 'Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5','Content-Type':'application/json'} ;
    Map data={
      "message": {
        "to": {"email":email},
        "template": "XF80945KP44XYCMN9F97JRAR82CR",
        "data": {}
      }
    };
    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        notification_end_point_url,
        headers:headers,
        body:payload
    );

    final Map data3=convert.jsonDecode(response.body);

  }



}