import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
class send_user_push{

//welcome email notivation
  send_user_push_notification(String token,String message,String title) async {

    final  notification_end_point_url = Uri.parse("https://api.courier.com/send");
    Map<String,String>headers={'Authorization: Bearer pk_prod_RR47K40C9E4JXQK3BBNV3QFVVND5'} as Map<String, String>;
    Map data={
      "message": {
        "to": {"firebaseToken":token},
        "template": "N2W6JANX1Y47HPQF87VZT8FJCA8A",
        "data": {"title":title,"message":message}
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
