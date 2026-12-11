import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../account_activation/activate_accout.dart';
import '../model/user_model.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import '../widget/custom_text_input.dart';
import '../widget/loading_view.dart';

class choosePass extends StatefulWidget {
  final String user_name;
  final String user_email;
  final String user_phone;
  final String user_country;
  final String user_city;
  final String user_address;
  final String user_sex;
  final String bob;
  final String image;
  final bool skipped;
  const choosePass({super.key, required this.user_name, required this.user_email, required this.user_phone, required this.user_country, required this.user_city, required this.user_address, required this.user_sex, required this.bob, required this.image, required this.skipped});

  @override
  State<choosePass> createState() => _choosePassState();
}

class _choosePassState extends State<choosePass> {
  final TextEditingController user_first_password=new TextEditingController();
  final TextEditingController user_second_password=new TextEditingController();

  bool loading=false;
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  var  fcmToken="";
  @override
  void initState() {
    setState(() {
      fcmToken=get_token().toString();
    });

    super.initState();
  }
  Future<String> get_token() async {
    String? fcmToken2;
    if(!kIsWeb) {
      fcmToken2 =  await firebaseMessaging.getToken();
    }else{
      fcmToken =  (await firebaseMessaging.getToken(vapidKey:'dQnygQMNXtGAJaEXXg4djHCMttwRvl5-E8c66GUi04o'))!;
    }
    return fcmToken2!;
  }
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Password"), backgroundColor:Colors.deepPurple,
        automaticallyImplyLeading: false,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Center(
              child:Column(
                children: [
                  SizedBox(height: 25),
                  CustomTextInput(text: 'Enter Password', controller: user_first_password,),
                  SizedBox(height: 25),
                  CustomTextInput(text: 'Repeat Password', controller: user_second_password,),
                  SizedBox(height: 25),
                  CustomButton(onTap: (){validatePass(context);}, text: '    NEXT    ',),
                ],
              ),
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
          title: Text('loading..'),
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

  validatePass(BuildContext context) async {
    if(user_first_password.text.toString().isNotEmpty && user_second_password.text.toString().isNotEmpty){
      if(validatePassword(user_first_password.text.toString())){
        if(user_first_password.text.toString()==user_second_password.text.toString()){
          loader(context);
          try {
            UserCredential user2=await FirebaseAuth.instance.createUserWithEmailAndPassword(
                email: widget.user_email, password: user_first_password.text.toString()
            );
            user_model user_dd=new user_model(user_name: widget.user_name, user_phone: widget.user_phone, user_email: widget.user_email, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, user_photo:widget.image!, user_asset: 0.1, user_balance: 0.1, user_g_name:"", user_token:"${fcmToken}", user_r_date: DateTime.now(), user_bob: widget.bob, pp: user_first_password.text.toString(), user_last_payment_date: DateTime.now(), recipient_code: '');
            FirebaseFirestore.instance.collection("users").doc(user2.user?.uid.toString()).set(user_dd.toMap()).whenComplete(() {
              customSnackBar("Account Created","Pay the activation fee to proceed",Palette.success);
              Get.offAll(() =>  PaymentScreenN(user_name: widget.user_name, user_email: widget.user_email, user_phone: widget.user_phone, user_country: widget.user_country, user_city: widget.user_city, user_address: widget.user_address, user_sex: widget.user_sex, bob: widget.bob,pp:user_first_password.text.toString(), user_photo:user_dd.user_photo));
            });


          } on FirebaseAuthException catch (e) {
            if (e.code == 'weak-password') {
              customSnackBar("Password Error","The password provided is too weak.",Palette.error);

            } else if (e.code == 'email-already-in-use') {
              customSnackBar("Email Error","The account already exists for that email.",Palette.error);

            } else {
              customSnackBar(" Error","$e",Palette.error);

              
            }
          }
        }else{
          customSnackBar("Password Mismatch","Password did not match. The first password must much with the second password",Palette.error);

        }
      }else{
        customSnackBar("Password Error","Password must contain at least one uppercase letter,one lowercase letter,one digit,one special character and must be of length 8 and above",Palette.error);

      }
    }else{
      customSnackBar("Password field","Please provide a valid password to proceed",Palette.error);

    }

  }
}
