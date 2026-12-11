import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:susujoints/home/dashboardScreen.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/custom_text_input.dart';
import '../widget/loading_view.dart';


class createGroupWidget extends StatefulWidget {
  final user_model user;
  createGroupWidget({Key? key,required this.user}) ;
  @override
  _createGroupWidgetState createState() => _createGroupWidgetState(user: this.user);
}
class _createGroupWidgetState extends State<createGroupWidget> {
  final user_model user;
  _createGroupWidgetState({required this.user}) ;
  String radioValue="WEEKLY";
  bool loading=false;
  @override
  Widget build(BuildContext context) {
    final TextEditingController A=new TextEditingController();
    final TextEditingController B=new TextEditingController();
    final TextEditingController C=new TextEditingController();
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CREATE GROUP',style: TextStyle(fontSize: 20,color:Colors.white,fontWeight: FontWeight.bold)),
        elevation: 2.0,
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.black),onPressed: (){
          Get.back();
        }),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
            child: Container(
              width:kIsWeb? size.width*0.8:size.width,
              child: Column(
                children: [
                  const SizedBox(height: 10,),
                  //Text('GROUP NAME'),
                  CustomTextInput(
                    key: const Key('input-A-code'),
                    text: "CHOOSE GROUP NAME",
                    controller: A,
                  ),
                  const SizedBox(height: 10,),

                  CustomTextInput(
                    key: const Key('input-B-code'),
                    text: "SET FUNDING AMOUNT(GHs)",
                    controller: B,
                  ),
                  const SizedBox(height: 10,),
                  CustomTextInput(
                    key: const Key('input-C-code'),
                    text: "SET GROUP SIZE",
                    controller: C,
                  ),
                  const SizedBox(height: 10,),
                  const Text('CHOOSE FUNDING TYPE'),
                  Row(
                    children: [
                      const Text("WEEKLY",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),
                      Radio(value: "WEEKLY", groupValue: radioValue,
                          onChanged:(v){
                            setState(() {
                              radioValue="WEEKLY";
                            });
                          }
                      ),
                      Container(width:5,),
                      const Text("MONTHLY",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),
                      Radio(value: "MONTHLY", groupValue: radioValue,
                          onChanged:(v){
                            setState(() {
                              radioValue="MONTHLY";
                            });
                          }
                      ),
                      Container(width:5,),

                      const Text("YEARLY",style: TextStyle(fontSize: 12,fontWeight: FontWeight.bold)),
                    Radio(value: "YEARLY", groupValue: radioValue,
                        onChanged:(v){
                          setState(() {
                            radioValue="YEARLY";
                          });
                        }
                    ),

                  ],),
                  ElevatedButton(
                    style:ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                    onPressed: () {
                      if(A.text !=null && B.text !=null && C.text !=null  ){
                        // Add an empty question to the list when the button is pressed;
                        if(int.parse(B.text)>=3 && int.parse(C.text)>=3){
                          setState(() {
                            loading=true;
                          });
                          loading?_showAlertDialog(context):"";
                          FirebaseFirestore.instance.collection("group").doc(A.text.toString()).get().then((valueA) {
                            if(valueA.exists){
                              Navigator.of(context).pop();
                              customSnackBar("Group name error","Group name already taken",Palette.error);
                            }else{
                              //create group
                              group_model group=new group_model(counter:0,group_name: A.text.toString(), funding_amount: B.text.toString(), funding_duration: radioValue, group_members_uid: [FirebaseAuth.instance.currentUser!.uid.toString()], next_funding_date: DateTime.now(), next_funding_reciepient_name: 'NOT SET YET', next_funding_reciepient_uid: 'NOT SET YET', group_admin_name: user.user_name, group_admin_phone: user.user_phone, group_admin_email: user.user_email, group_status: false, g_size: int.parse(C.text), group_members_token: [user.user_email], groupAdmin_token: user.user_token);
                              FirebaseFirestore.instance.collection("group").doc(A.text.toString()).set(group.toMap()).whenComplete(() {
                                FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser!.uid.toString()).update({"user_g_name":A.text.toString()}).whenComplete(() {
                                  //creating payment list
                                  FirebaseFirestore.instance.collection("payment_list").doc(A.text.toString()).collection("details").doc(FirebaseAuth.instance.currentUser!.uid.toString()).set({
                                    "name":user.user_name,
                                    "photo":user.user_photo,
                                    "user_id":FirebaseAuth.instance.currentUser!.uid.toString(),
                                    "date":DateTime.now(),
                                    "position":1,
                                    "email":user.user_email
                                  });
                                  FirebaseFirestore.instance.collection("funding_counter").doc(group.group_name).set({
                                    "counter":0,
                                  });
                                  Navigator.of(context).pop();
                                  customSnackBar("Group created","You have successfully created your susu group",Palette.success);
                                  Get.offAll(() =>  dashboard(group: group, user: user,));

                                });
                              });

                            }
                          });
                        }else{
                          Navigator.of(context).pop();
                          customSnackBar("Funding Amount Error!!","Please funding amount and group size must be an integer and grater than 3",Palette.error);
                        }
                      }else{
                        Navigator.of(context).pop();

                        customSnackBar("Error!!","Please provide a valid information to create your group",Palette.error);
                      }
                    },
                    child:const Text('CREATE'),
                  ),

                ],
              ),
            ),
          ),
    )
    );
  }
  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: Text('creating group..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    ).then((_) {
      if (!loading) {
        Navigator.of(context).pop();
      }
    });
  }
}
