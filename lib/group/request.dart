import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/color_constants.dart';
import '../mailer/send_mail.dart';
import '../model/group_model.dart';
import '../model/request_model.dart';
import '../model/user_model.dart';
import '../push/send_push.dart';
import '../theme/palette.dart';
import '../user_authentication/loginScreen.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import '../home/dashboardScreen.dart';

class RequestScreen extends StatefulWidget {
  final group_model group;
  final user_model user;

  RequestScreen({required this.group,required this.user});
  @override
  _RequestScreenState createState() => _RequestScreenState(group: this.group,user:this.user);
}

class _RequestScreenState extends State<RequestScreen> {
  // Bubble length state management
  final group_model group;
  final user_model user;

  _RequestScreenState({required this.group,required this.user});
  late String selectId;
  late int selectAction;
  bool show_dialog=false;
  late group_model groupN;
  String vecant_position="";
  String vecant_key="";

  @override
  void initState() {
    FirebaseFirestore.instance.collection("vecant").doc(user.user_g_name).collection("details").get().then((sanke) {
      var dde=sanke.docs.first.data()!;
      if(sanke.docs.first.exists){
        setState(() {
          vecant_position=dde["position"];
          vecant_key=sanke.docs.first!.id;
        });
      }
    });
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    // print(selectId.toLowerCase() + ' --- ' + selectAction.toString());
    return  Scaffold(
      appBar:  AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title: const Text("Requests",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
        //actions: <Widget>[buildPopupMenu()],
      ),
      body:StreamBuilder<QuerySnapshot>(
          stream:FirebaseFirestore.instance.collection('group').doc("Request").collection(group.group_name).snapshots(),
          builder: (context,snapshot){
            if(snapshot.hasError){
              return Text(snapshot.error.toString());
            }
            if(!(snapshot.hasData)){
              return LoadingView();
            }
            return ListView.builder(itemCount: snapshot.data?.docs.length,itemBuilder: (context,index){

              return  buildItem(context, snapshot.data?.docs[index]);
            });


          }
      ),
    );
  }



  Widget buildItem(BuildContext context, DocumentSnapshot? document) {
    Size size = MediaQuery.of(context).size;

    if (document != null) {
      request_model userChat=request_model.fromSnapshot(document);
      //UserChat userChat = UserChat.fromDocument(document);
      if (userChat.id == "${FirebaseAuth.instance.currentUser?.uid}") {
        return SizedBox.shrink();
      } else {
        return Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
                children: [
                  Row(
                    children: <Widget>[
                      Material(
                        child: userChat.avatar.isNotEmpty
                            ? Image.network(
                          userChat.avatar,
                          fit: BoxFit.cover,
                          width: 50,
                          height: 50,
                          loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                            if (loadingProgress == null) return child;
                            return Container(
                              width: 50,
                              height: 50,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: ColorConstants.themeColor,
                                  value: loadingProgress.expectedTotalBytes != null &&
                                      loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              ),
                            );
                          },
                          errorBuilder: (context, object, stackTrace) {
                            return Icon(
                              Icons.account_circle,
                              size: 50,
                              color: ColorConstants.greyColor,
                            );
                          },
                        )
                            : Icon(
                          Icons.account_circle,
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
                                  '${userChat.name} requested to join your group',
                                  maxLines: 1,
                                  style: TextStyle(color: ColorConstants.primaryColor),
                                ),
                                alignment: Alignment.centerLeft,
                                margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                              ),
                              Container(
                                child: Text(
                                  'Date ${userChat.Date}',
                                  maxLines: 1,
                                  style: TextStyle(color: ColorConstants.primaryColor),
                                ),
                                alignment: Alignment.centerLeft,
                                margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                              )
                            ],
                          ),
                          margin: EdgeInsets.only(left: 20),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomButton(
                        key: const Key('btn-approve-conf'),
                        text: "APPROVE",
                        onTap: () async {
                            if(group.group_members_uid.length<group.g_size){
                              setState(() {
                                show_dialog=true;
                              });
                              show_dialog?_showAlertDialog(context):"";

                              FirebaseFirestore.instance.collection("users").doc(userChat.id).get().then((user_check) {
                                if(user_check["user_g_name"].toString().isEmpty){
                                  var bene_name="";
                                  var bene_uid="";

                                  FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").get().then((value) => {

                                    FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").doc(userChat.id).set({
                                      "name":userChat.name,
                                      "photo":userChat.avatar,
                                      "user_id":userChat.id,
                                      "date":userChat.Date,
                                      "position":vecant_position==""?value.size+1:vecant_position,
                                      "email":user_check["user_email"],
                                    })

                                  });
                                  vecant_position!=""?FirebaseFirestore.instance.collection("vecant").doc(user.user_g_name).collection("details").doc(vecant_key).delete():null;
                                  List mmUpdate=group.group_members_uid;
                                  mmUpdate.add(userChat.id);
                                  if(group.g_size==mmUpdate.length){
                                    if(group.funding_duration=="WEEKLY"){
                                      FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").where("position",isEqualTo:1).get().then((first_beneficiary_value) => {

                                          FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                          "group_status":true,
                                          "next_funding_date":DateTime.now().add(Duration(days:7)),
                                          "next_funding_reciepient_name":first_beneficiary_value.docs.first.data()['name'],
                                          "next_funding_reciepient_uid":first_beneficiary_value.docs.first.data()['user_id'],
                                          }),
                                      });
                                      send_group_active_notification_to_all_member(DateTime.now().add(Duration(days:7)));
                                    }


                                    if(group.funding_duration=="MONTHLY"){
                                      FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").where("position",isEqualTo:1).get().then((first_beneficiary_value) => {

                                        FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                          "group_status":true,
                                          "next_funding_date":DateTime.now().add(Duration(days:30)),
                                          "next_funding_reciepient_name":first_beneficiary_value.docs.first.data()['name'],
                                          "next_funding_reciepient_uid":first_beneficiary_value.docs.first.data()['user_id'],
                                        }),
                                      });

                                      send_group_active_notification_to_all_member(DateTime.now().add(Duration(days:30)));
                                    }
                                    if(group.funding_duration=="YEARLY"){
                                      FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").where("position",isEqualTo:1).get().then((first_beneficiary_value) => {

                                        FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                          "group_status":true,
                                          "next_funding_date":DateTime.now().add(Duration(days:365)),
                                          "next_funding_reciepient_name":first_beneficiary_value.docs.first.data()['name'],
                                          "next_funding_reciepient_uid":first_beneficiary_value.docs.first.data()['user_id'],
                                        }),
                                      });

                                      send_group_active_notification_to_all_member(DateTime.now().add(Duration(days:365)));
                                    }

                                  }
                                  List my_tokens=group.group_members_token;
                                  my_tokens.add(user_check["user_email"].toString());
                                  FirebaseFirestore.instance.collection("users").doc(userChat.id).update({
                                    "user_g_name":group.group_name
                                  }).whenComplete(() {
                                    FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                      "group_members_uid":mmUpdate,
                                      "group_members_token":my_tokens,
                                    }).whenComplete(() async {
                                      FirebaseFirestore.instance.collection('group').doc("Request").collection(group.group_name).doc(userChat.id).delete();
                                      setState(() {
                                        show_dialog=false;
                                      });

                                      //notify all users
                                      final pushmessage=send_user_mail();
                                      pushmessage.send_user_group_request_approval_notification(user_check["user_email"].toString());

                                      customSnackBar("User","Approved successfully join this group",Palette.success);
                                      Navigator.of(context).pop();
                                      FirebaseFirestore.instance.collection("group").doc(group.group_name).get().then((valuew) {
                                        var gf=valuew.data()!;

                                          groupN=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);
                                      }).whenComplete(() {
                                        Get.offAll(() => dashboard(group: groupN!, user: user!,));
                                      });
                                      //Get.offAll(() => dashboard(group: group!, user: user!,));

                                    });
                                  });
                                }else{
                                  setState(() {
                                    show_dialog=false;
                                  });
                                  customSnackBar("Error approving user request","User already in another group. Cancel request",Palette.error);
                                  Navigator.of(context).pop();

                                }
                              });
                            }else{
                              setState(() {
                                show_dialog=false;
                              });
                              customSnackBar("Error joining this group","This group is full",Palette.error);
                              Navigator.of(context).pop();
                            }


                        },
                      ),
                      CustomButton(
                        key: const Key('btn-cancel-decl'),
                        text: "CANCEL",
                        onTap: () {
                          FirebaseFirestore.instance.collection('group').doc("Request").collection(group.group_name).doc(userChat.id).delete();
                          customSnackBar("Request Cancel","This request has been cancelled!",Palette.success);

                        },
                      )
                    ],
                  )
                ],
              ),

            margin: EdgeInsets.only(bottom: 10, left: 5, right: 5),
          ),
        );
      }
    } else {
      return SizedBox.shrink();
    }
  }


  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: Text('approving..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    ).then((_) {
      if (!show_dialog) {
        Navigator.of(context).pop();
      }
    });
  }

  send_group_active_notification_to_all_member(DateTime date){
    group.group_members_token.forEach((element) async {
      //notify all users
      final pushmessage=send_user_push();
      pushmessage.send_user_push_notification( element, "Group status has become active and funding date set","First funding date for the group has been set to ${date}");


    });
  }
}