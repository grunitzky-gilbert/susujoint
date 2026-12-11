import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/settings/logout_popup.dart';
import 'package:susujoints/settings/updatePhone.dart';
import 'package:susujoints/settings/update_group_size.dart';
import '../constants/color_constants.dart';
import '../freind/my_freinds.dart';
import '../groupChat/full_photo_page.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import 'change_password.dart';
import 'item_card.dart';
import 'package:share_plus/share_plus.dart';
class settingScreen extends StatefulWidget {
  final group_model group;
  final user_model user;
   settingScreen({super.key,required this.group,required this.user});

  @override
  State<settingScreen> createState() => _settingScreenState(group: this.group, user: user);
}

class _settingScreenState extends State<settingScreen> {
  final group_model group;
  final user_model user;
  _settingScreenState({required this.group,required this.user});
  Widget _arrow() {
    return Icon(
      Icons.arrow_forward_ios,
      size: 20.0,
    );
  }

  String payment_type="";
  String account="";
  String provider="";
  String vecant_position="";

  @override
  void initState() {
    FirebaseFirestore.instance.collection("user_payment_method").doc(FirebaseAuth.instance.currentUser!.uid.toString()).get().then((sank) {
      var pf=sank.data()!;

      if(pf['payment_method']=="momo"){
        setState(() {
          payment_type="momo";
          provider=pf['provider'];
          account=pf['user_account_number'];
        });
        //make a call to momo payment function

      }

      if(pf['payment_method']=="card"){
        var cdd=pf['user_card'];
        setState(() {
          payment_type="card";
          provider="card";
          account=cdd['cardNumber'];
        });
      }


    });

    FirebaseFirestore.instance.collection("vecant").doc(group.group_name).collection("details").doc(FirebaseAuth.instance.currentUser!.uid.toString()).get().then((sanke) {
      var dde=sanke.data()!;
      setState(() {
        vecant_position=dde["position"];
      });
    });

    super.initState();


  }

  @override
  Widget build(BuildContext context) {
    var brightness = MediaQuery.of(context).platformBrightness;
    Size size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.transparent,
      appBar:  AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.home,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title:  Text("Account",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
        //actions: <Widget>[buildPopupMenu()],
      ),
      body: SingleChildScrollView(
        child:Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1: 0),
          child:Container(
          width:kIsWeb? size.width*0.8:size.width,
          //color: (brightness == Brightness.light) ? Color(0xFFF7F7F7) : Color(0xFF000000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child: Material(
                  child: InkWell(
                    onTap:(){
                      Get.to(()=>FullPhotoPage(url: user.user_photo,));
                    },
                    child: Image.network(
                      user.user_photo,
                      loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            color: ColorConstants.themeColor,
                            value: loadingProgress.expectedTotalBytes != null &&
                                loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                      errorBuilder: (context, object, stackTrace) {
                        return Icon(
                          Icons.account_circle,
                          size: 100,
                          color: ColorConstants.greyColor,
                        );
                      },
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  borderRadius: BorderRadius.all(
                    Radius.circular(18),
                  ),
                  clipBehavior: Clip.hardEdge,
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 16),
                child: Text(
                  'App Settings',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                     ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              ItemCard(
                title: "${user.user_name}",
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: null,
                callback: () {
                  customSnackBar("Name"," not changeable",Palette.error);

                  print('Tap Settings Item 01');
                },
                textColor: null,
                art: Icons.person,
              ),
              ItemCard(
                title: "My Friends",
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: null,
                callback: () {
                  Get.to(()=>myFreindsList(user: user,));
                },
                textColor: null,
                art: Icons.person,
              ),
              ItemCard(
                title: user.user_g_name!=""?"${user.user_g_name}":"Not Yet",
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: null,
                callback: () {
                  customSnackBar("Group name"," not changeable",Palette.error);

                  print('Tap Settings Item 01');
                },
                textColor: null,
                art: Icons.group,
              ),
              ItemCard(
                title: "${payment_type}",
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {
                  //changing payment other
                  customSnackBar("Payment method"," not changeable",Palette.error);

                },
                art:Icons.add_card,
                textColor: null,
              ),
              SizedBox(
                height: 40,
              ),
              Container(
                padding: EdgeInsets.only(left: 16),
                child: const Text(
                  'Others',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF999999)),
                ),
              ),
              group.group_admin_phone!=user.user_phone?SizedBox(
                height: 10,
              ):SizedBox.shrink(),
              group.group_admin_phone!=user.user_phone? ItemCard(
                title: 'CHANGE GROUP SIZE',
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {
                  Get.to(()=>updateGroupSizeScreen(group: group));
                  print('Tap Settings Item 02');
                }, textColor: null,
                art: Icons.edit_note,
              ):SizedBox.shrink(),
              SizedBox(
                height: 10,
              ),
              ItemCard(
                title: 'CHANGE PASSWORD',
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {
                  Get.to(()=>uppdatePScreen());
                  print('Tap Settings Item 02');
                }, textColor: null,
                art: Icons.edit_note,
              ),
              ItemCard(
                title: 'UPDATE PHONE NUMBER',
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {
                  print('Tap Settings Item 03');
                  Get.to(() =>  uppdatePhoneScreen());

                }, textColor: null,
                art: Icons.edit_note,
              ),
              ItemCard(
                title: 'INVITE FRIENDS ',
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {
                  Share.share(
                    '${user.user_name} invite you to join ${user.user_g_name} on susujoint. Join us build future together through group contribution https://bit.ly/4aN2YPL',
                  );

                },
                art: Icons.share,
              ),
              ItemCard(
                title: 'LEAVE GROUP',
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {
                  print('Tap Settings Item 05');
                  //group
                  if(group.group_admin_phone!=user.user_phone){
                    customSnackBar("Error!","Sorry you can leave the group. Contact customer support for help",Palette.error);
                    /*group.group_members_uid.remove(FirebaseAuth.instance.currentUser?.uid.toString());
                  FirebaseFirestore.instance.collection("group").doc(user.user_g_name).update({
                    "group_members_uid":group.group_members_uid,
                    "group_status":false
                  }).whenComplete(() {
                    FirebaseFirestore.instance.collection("vecant").doc(user.user_g_name).collection("details").add({
                      "position":vecant_position
                    });
                    FirebaseFirestore.instance.collection("payment_list").doc(user.user_g_name).collection("details").doc(FirebaseAuth.instance.currentUser!.uid.toString()).delete().whenComplete(() {
                      FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                        "user_g_name":""
                      }).whenComplete(() {
                        customSnackBar("Group","You left your current susu group",Palette.success);
                      });
                    });
                  });*/
                  }else{
                    customSnackBar("Error!","Sorry you can leave the group because you are admin of this group",Palette.error);
                  }



                },
                art: Icons.exit_to_app,
              ),
              ItemCard(
                title: 'LOGOUT',
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {
                  showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) {
                        return LogoutPopup();
                      });
                },
                art:Icons.exit_to_app,
              ),
              ItemCard(
                title: 'DELETE ACCOUNT',
                color: (brightness == Brightness.light) ? Colors.white : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: _arrow(),
                callback: () {

                  group.group_members_uid.remove(FirebaseAuth.instance.currentUser?.uid.toString());
                  FirebaseFirestore.instance.collection("vecant").doc(user.user_g_name).collection("details").add({
                    "position":vecant_position
                  });
                  FirebaseFirestore.instance.collection("payment_list").doc(user.user_g_name).collection("details").doc(FirebaseAuth.instance.currentUser!.uid.toString()).delete();
                  FirebaseFirestore.instance.collection("group").doc(user.user_g_name).update({
                    "group_members_uid":group.group_members_uid,
                    "group_status":false
                  }).whenComplete(() {
                    FirebaseAuth.instance.currentUser?.delete().whenComplete(() {
                      customSnackBar("User ","deleted successful",Palette.success);

                    });
                  });
                  print('Tap Settings Item 07');
                },
                art: Icons.delete,
              ),
              SizedBox(
                height: 15,
              ),

              ItemCard(
                title: 'version',
                color: (brightness == Brightness.light) ? Colors.white  : Theme.of(context).scaffoldBackgroundColor,
                rightWidget: Center(
                  child: Text('turtle',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                      )
                  ),
                ),
                callback: () {},
              ),

            ],
          ),
        ),
      ),
      ),
    );
  }
}

