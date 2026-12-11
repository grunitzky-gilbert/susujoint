import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/user_authentication/ppHashed.dart';
import 'package:susujoints/widget/widget.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../widget/loading_view.dart';


class chooseAvartar extends StatefulWidget {
  final String user_name;
  final String user_email;
  final String user_phone;
  final String user_country;
  final String user_city;
  final String user_address;
  final String user_sex;
  final String bob;
  const chooseAvartar({super.key, required this.user_name, required this.user_email, required this.user_phone, required this.user_country, required this.user_city, required this.user_address, required this.user_sex, required this.bob});
  @override
  State<chooseAvartar> createState() => _chooseAvartarState();
}

class _chooseAvartarState extends State<chooseAvartar> {
  XFile? image;
   String imagePath="";
   bool skip=false;
  final ImagePicker _picker = ImagePicker();
  String downloadUrl2="";
  bool loading=false;

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Image"), backgroundColor:  Colors.deepPurple,
        automaticallyImplyLeading: false,
        shape: const RoundedRectangleBorder(
          borderRadius:  BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
              children: [
                const SizedBox(height: 25),
               const Text("No image selected. Choose image"),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children:[
                      CustomButton(onTap: (){
                        seleteMyImage(context);
                        }, text: 'CHOOSE IMAGE',),
                      const SizedBox(width: 25),
                      CustomButton(onTap: (){CallNext(context);}, text: ' SKIP ',),
                ]),

              ],
            ),
          ),
        ),
      ),
    );
  }
  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: const Text('uploading...'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    );
  }
  void loader(BuildContext context) async {
    setState(() {
      loading = true;
    });

    await _showAlertDialog(context);

    // Simulate authentication
    await Future.delayed(Duration(seconds: 20));

    setState(() {
      loading = false;
    });
  }
  CallNext(BuildContext context) async{
    loader( context);
    var pic="https://firebasestorage.googleapis.com/v0/b/susujoint-codevista.appspot.com/o/user%2Fdefault_user.png?alt=media&token=11acb468-31ad-46a5-a647-b6e9fa01e8f4";
    Get.offAll(() =>  choosePass(user_name: widget.user_name, user_email: widget.user_email, user_phone: widget.user_phone, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, bob: widget.bob,image:pic, skipped: skip,));

  }
   seleteMyImage(BuildContext context) async{
    // Pick an image from the gallery or camera
     loader( context);
    if (kIsWeb) {
      image = await _picker.pickImage(source: ImageSource.gallery);
    } else {
      image = await _picker.pickImage(source: ImageSource.gallery);
    }
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    // Check if an image was picked
    if (image != null) {
      // Upload the image to Firebase Storage
      final storageRef = FirebaseStorage.instance.ref().child(fileName);
      if (kIsWeb) {
        await storageRef.putData(await image!.readAsBytes());
      } else {
        await storageRef.putFile(File(image!.path));
      }
      // Get the download URL of the uploaded image
      final String downloadUrl = await storageRef.getDownloadURL();
      Get.offAll(() =>  choosePass(user_name: widget.user_name, user_email: widget.user_email, user_phone: widget.user_phone, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, bob: widget.bob,image:downloadUrl, skipped: skip,));

    }else{
     customSnackBar("Error ","Error uploading Image! Please try again later",Palette.error);

     }

  //NextScreen(context);
  }
  NextScreen(BuildContext context)  {
    if(downloadUrl2!=""){
      //moving to password screen
      Get.offAll(() =>  choosePass(user_name: widget.user_name, user_email: widget.user_email, user_phone: widget.user_phone, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, bob: widget.bob,image:downloadUrl2, skipped: skip,));
    }else{
      customSnackBar("Image must not be empty","Please click on CHANGE IMAGE BUTTON  to select image to proceed",Palette.error);

    }

  }
}
