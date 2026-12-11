import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../constants/color_constants.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';

class requestFundingScreen extends StatefulWidget {
  final List<user_model> users;
  final group_model group;
  final List<String> members_uid;

  requestFundingScreen({super.key,required this.users,required this.group,required this.members_uid});
  @override
  State<requestFundingScreen> createState() => _requestFundingScreenState(users: this.users, group: this.group, members_uid: this.members_uid);
}

class _requestFundingScreenState extends State<requestFundingScreen> {
  final List<user_model> users;
  final group_model group;
  final List<String> members_uid;
  _requestFundingScreenState({required this.users,required this.group,required this.members_uid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text("Request Funding"), ),
        backgroundColor: Colors.deepPurple,
      ) ,
      body: SingleChildScrollView(
        child:null ,
      ),
    );
  }
  Widget buildItem(BuildContext context, user_model user,String members_uid) {

    if (user != null) {
      if (user.user_last_payment_date == group.next_funding_date) {
        return SizedBox.shrink();
      } else {
        return Container(
          child: TextButton(
            child: Row(
              children: <Widget>[
                Material(
                  child:  Icon(
                    Icons.group,
                    size: 50,
                    color: ColorConstants.greyColor,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  clipBehavior: Clip.hardEdge,
                ),
                Flexible(
                  child: Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                          child: Text(
                            'NAME ${user.user_name.toUpperCase()}',
                            maxLines: 1,
                            style: TextStyle(color: ColorConstants.primaryColor),
                          ),
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                        ),
                        Container(
                          child: Text(
                            'LAST FUNDING DATE ${user.user_last_payment_date} ',
                            maxLines: 1,
                            style: TextStyle(color: ColorConstants.primaryColor),
                          ),
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                        ),
                    
                    
                      ],
                    ),
                    margin: EdgeInsets.only(left: 20),
                  ),
                ),
                //join button

                ElevatedButton(
                  style:ElevatedButton.styleFrom(backgroundColor:Colors.deepPurple),
                  onPressed: () {
                    //request payment
                    FirebaseFirestore.instance.collection("user_payment_method").doc(members_uid).get().then((value) {
                      if(value['']=="momo"){

                      }else{

                      }
                    });

                    },
                  child:Text('REQUEST FUND'),
                )

              ],
            ),
            onPressed: () {
        

            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(ColorConstants.greyColor2),
              shape: MaterialStateProperty.all<OutlinedBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
          ),
          margin: EdgeInsets.only(bottom: 10, left: 5, right: 5),
        );
      }
    } else {
      return SizedBox.shrink();
    }
  }
}
