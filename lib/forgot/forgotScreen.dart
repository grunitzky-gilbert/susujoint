import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../responsive.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';

class forgotScreen extends StatefulWidget {
  static const String routeName='/forgotScreen';
  static Route route() {
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_) => forgotScreen(),
    );
  }
  forgotScreen({super.key});
  @override
  State<forgotScreen> createState() => _forgotScreenState();
}
class _forgotScreenState extends State<forgotScreen> {
   final TextEditingController user_email=new TextEditingController();
   final formKey=GlobalKey<FormState>();
   bool loading=false;


   @override
  Widget build(BuildContext context) {
     Size size = MediaQuery.of(context).size;

     final emailField=TextFormField(autofocus: false,controller: user_email,keyboardType: TextInputType.emailAddress,/*validator: (){},*/onSaved:(value){user_email.text=value!;} ,textInputAction: TextInputAction.next,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your email';
        }
        return null;
      },

      decoration: InputDecoration(
        prefixIcon: Icon(Icons.email),
        labelText: 'Email',
        contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
        hintText: "Email",
        border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
      ),);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title: Center(child: Text("Forgot Password"), ),backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ) ,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 25),
                emailField,
                SizedBox(height: 25),
                CustomButton(
                    text: 'Reset Password', onTap:(){
                       if(user_email.text.isNotEmpty &&user_email.text.contains('@')&&user_email.text.contains('.')) {
                        setState((){
                          loading=true;
                        });
                        loading?_showAlertDialog(context):null;
                         requestNewPass(user_email.text.toString());
                       }else{
                         setState((){
                           loading=false;
                         });
                         customSnackBar("Email error!!","Please provide a valid email",Palette.error);

                       }

                    }
                ) ,
              ],
            ),
          ),
        ),
      ),
    );

  }

  void requestNewPass(String user_email) async {
     await FirebaseAuth.instance.sendPasswordResetEmail(email:user_email ).whenComplete(() {
       customSnackBar("Password Reset","Follow the instructions sent to your email to reset your password.",Palette.success);
      Get.back();
     });

  }
   Future<void> _showAlertDialog(BuildContext context) async {
     await showDialog<void>(
       context: context,
       barrierDismissible: false, // user must tap button!
       builder: (BuildContext context) {
         return AlertDialog( // <-- SEE HERE
           title: const Text('Processing ...'),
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
