import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../home/dashboardScreen.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/custom_text_input.dart';

class uppdatePScreen extends StatefulWidget {
  const uppdatePScreen({super.key});

  @override
  State<uppdatePScreen> createState() => _uppdatePScreenScreenState();
}

class _uppdatePScreenScreenState extends State<uppdatePScreen> {
  final codeController = TextEditingController();
  final codeController_new = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title:Text("Change Password",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
        //actions: <Widget>[buildPopupMenu()],
      ),
      body: Padding(
        padding: EdgeInsets.only(left: kIsWeb ? size.width*0.2 : 0,right: kIsWeb ? size.width*0.2 : 0),
        child: Container(
          width:kIsWeb? size.width*0.6:size.width,
          child: SingleChildScrollView(
            child:Column(
              children: [
                CustomTextInput(
                  key: const Key('input-code'),
                  text: "Enter old password",
                  controller: codeController,
                ),
                CustomTextInput(
                  key: const Key('input-code2'),
                  text: "Enter new password",
                  controller: codeController_new,
                ),
                ElevatedButton(
                  style:ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                  onPressed: () async {


                    if(validatePassword(codeController_new.text.toString())==true){
                      try{
                        final  credentials= await FirebaseAuth.instance.signInWithEmailAndPassword(email: FirebaseAuth.instance.currentUser!.email.toString(), password:codeController.text ).whenComplete(() {
                        });
                        FirebaseAuth.instance.currentUser?.reauthenticateWithCredential(credentials as AuthCredential).whenComplete(() {
                          FirebaseAuth.instance.currentUser?.updatePassword(codeController_new.text.toString()).whenComplete(() {
                            FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                              "pp":codeController_new.text
                            }).whenComplete(() {
                              customSnackBar("Password","Update successful",Palette.success);
                              Get.back();
                            });
                          });
                        });
                      } on FirebaseAuthException catch (e){
                        if(e.code=='user-not-found'){
                          customSnackBar("User not found ","User currently do not exit. try again",Palette.error);

                        }else if(e.code=='wrong-password'){
                          customSnackBar("Old Password ","Old password incorrect",Palette.error);

                        }
                      }
                      FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                        "pp":codeController_new
                      }).whenComplete(() {
                        customSnackBar("Password","Update successful",Palette.success);
                        Get.back();
                      });
                    }else{
                      customSnackBar("Password Error","Password must contain at least one uppercase letter,one lowercase letter,one digit,one special character and must be of length 8 and above",Palette.error);
                    }


                  },
                  child:const Text('SAVE'),
                )

              ],
            ),
          ),
        ),
      ),
    );

  }
  bool validatePassword(String password) {
    // Check if the password is at least 8 characters long
    if (password.length < 8) {
      return false;
    }

    // Check if the password contains at least one uppercase letter
    if (!password.contains(RegExp(r'[A-Z]'))) {
      return false;
    }

    // Check if the password contains at least one lowercase letter
    if (!password.contains(RegExp(r'[a-z]'))) {
      return false;
    }

    // Check if the password contains at least one digit
    if (!password.contains(RegExp(r'[0-9]'))) {
      return false;
    }

    // Check if the password contains at least one special character
    if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return false;
    }

    // If all conditions pass, the password is valid
    return true;
  }
}
