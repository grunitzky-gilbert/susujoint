import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/custom_text_input.dart';

class uppdatePhoneScreen extends StatefulWidget {
  const uppdatePhoneScreen({super.key});
  @override
  State<uppdatePhoneScreen> createState() => _uppdatePhoneScreenState();
}

class _uppdatePhoneScreenState extends State<uppdatePhoneScreen> {
  final codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title:const Center(child:  Text("Update Contact",style:TextStyle(color:Colors.black))),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
        //actions: <Widget>[buildPopupMenu()],
      ),
      body: SingleChildScrollView(
        child:Column(
          children: [
            CustomTextInput(
              key: const Key('input-code'),
              text: "Enter Phone number",
              controller: codeController,
            ),
            ElevatedButton(
              style:ElevatedButton.styleFrom(backgroundColor:Colors.deepPurple),
              onPressed: () {
                if(codeController.text !=null && codeController.text.length>8 && codeController.text.numericOnly==true){
                  FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                    "user_phone":codeController.text
                  }).whenComplete(() {
                    customSnackBar("Phone number","Update successful",Palette.success);
                    Get.back();
                  });
                }else{
                  customSnackBar("Phone number","Update error. Phone number must be numbers only and must be above 9 digits. Add country code",Palette.success);
                }


              },
              child:const Text('SAVE'),
            )

          ],
        ), 
      ),
    );
  }
}
