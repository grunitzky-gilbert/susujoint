import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

import '../model/user_model.dart';
import 'avatar_image.dart';

class groupInfoItem extends StatelessWidget {
  final String group_name;
  final String funding_amount;
  final String funding_type;
  final String current_fund_receipient;
  final DateTime next_fund_receipent;
  final String status;
  final int counter;
  final int group_size;
  final user_model user;
  const groupInfoItem( {Key? key,required this.counter,required this.group_size ,required this.group_name, required this.funding_amount,required this.funding_type,required this.current_fund_receipient,required this.next_fund_receipent,required this.status,required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.deepPurple,
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AvatarImage(user.user_photo, isSVG: false, width: 100, height: 100),
                  //Image.asset('assets/images/logo.png',height: 100,width: 100,fit:BoxFit.cover,),
                  Container(width: 20,),
                  Expanded(child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 5,),
                      ListTile(
                        leading: Icon(Icons.group,color:Colors.white),
                        title: Text(" ${group_name.toUpperCase()}",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color:Colors.white)),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(status.toUpperCase()=="ACTIVE"?Icons.check_circle:Icons.radio_button_unchecked,color:Colors.white),
                        title: Text("STATUS: ${status.toUpperCase()}",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color:Colors.white)),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.monetization_on,color:Colors.white),
                        title: Text("FUNDING AMOUNT: GHS $funding_amount",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color:Colors.white)),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.timer,color:Colors.white),
                        title: Text("DURATION: ${funding_type.toUpperCase()}",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color:Colors.white)),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.person,color:Colors.white),
                        title: Text("BENEFICIARY: ${current_fund_receipient.toUpperCase()}",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color:Colors.white)),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.calendar_month,color:Colors.white),
                        title: Text("FUNDING DATE ${current_fund_receipient.toUpperCase()}",style: TextStyle(fontSize: 10,fontWeight: FontWeight.bold,color:Colors.white)),
                      ),
                   CircularPercentIndicator(
                        radius: 30.0,
                        lineWidth: 4.0,
                        percent:(counter/(group_size)) ,
                        center: new Text("${counter} / ${(group_size)}"),
                        progressColor: Colors.white,
                      ),
                    ],
                  )
                  ),
                ],
              ),
              const SizedBox(height: 10,),

            ],
          ),
        ),
      ),
    );
  }


}
