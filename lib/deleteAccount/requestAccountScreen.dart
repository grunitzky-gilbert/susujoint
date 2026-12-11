import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../landing/land.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';

class DeleteAccountPage extends StatefulWidget {
  static const String routeName='/DeleteAccountPage';
  static Route route(){
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_)=>DeleteAccountPage(),
    );

  }
  @override
  _DeleteAccountPageState createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends State<DeleteAccountPage> {
  final TextEditingController user_email=new TextEditingController();
  final TextEditingController user_password=new TextEditingController();
  final formKey=GlobalKey<FormState>();
  bool _confirmed = false;
  bool loading=false;


  @override
  Widget build(BuildContext context) {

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
    final passField=TextFormField(autofocus: false,
        controller: user_password,obscureText: true,
        onSaved:(value){user_password.text=value!;} ,textInputAction: TextInputAction.done,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your password';
          }
          // You can add more email validation logic if needed.
          return null;
        },
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.vpn_key),
          labelText: 'Password',
          contentPadding: EdgeInsets.fromLTRB(20, 15, 20, 15),
          hintText: "Password",
          border:OutlineInputBorder(borderRadius: BorderRadius.circular(10),),
        )
    );

    Size size = MediaQuery.of(context).size;



    return Scaffold(
      appBar: AppBar(
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title: Center(child: Text("Delete Account"), ),backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ) ,
      body: Padding(
        padding: EdgeInsets.only(left: !kIsWeb ? size.width*0.2 : 0,right: !kIsWeb ? size.width*0.2 : 0),
        child: Container(
          width:kIsWeb? size.width*0.5:size.width,
         child: SingleChildScrollView(
           child: Padding(
             padding: EdgeInsets.only(left: kIsWeb? size.width*0.2 : 0),
             child: Container(
               width:kIsWeb? size.width*0.6:size.width,
               height: size.height * 0.6,
               color: Colors.white,
               child:Padding(
                 padding: const EdgeInsets.all(26.0),
                 child: Form(
                   key: formKey,
                   child: Column(
                     mainAxisAlignment: MainAxisAlignment.center,
                     crossAxisAlignment: CrossAxisAlignment.center,
                     children: <Widget>[
                       SizedBox(height: 25),
                       Text('Are you sure you want to delete your account?'),
                       SizedBox(height: 25),
                       emailField,
                       SizedBox(height: 25),
                       passField,
                       SizedBox(height: 25),
                       CustomButton(
                           text: '                 DELETE ACCOUNT                ', onTap:(){
                         setState(() {
                           loading=true;
                         });
                         authenticate_user(context);
                       }
                       ) ,


                       SizedBox(height: 25),
                     ],
                   ),
                 ),
               ),
             ),
           ),

         ) ,
      ),
      ),
    );

  }
  Future<void> _showAlertDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: const Text('Deleting ...'),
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


  authenticate_user(BuildContext context) async {
    loading?_showAlertDialog():null;
    if(user_email.text.isNotEmpty &&user_email.text.contains('@')&&user_email.text.contains('.')){
      if(user_password.text.isNotEmpty){
        try{
          final credentials=await FirebaseAuth.instance.signInWithEmailAndPassword(email: user_email.text, password: user_password.text);
          FirebaseFirestore.instance.collection("Valid_users").doc(credentials.user?.uid.toString()).get().then((my_payment) {
            if(my_payment.exists){
              user_model? user;
              group_model? group;

              FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).get().then((value) {
                var df = value.data()!;
                user = new user_model(user_name: df['user_name'],
                    user_email: df['user_email'],
                    user_phone: df['user_phone'],
                    user_country: df['user_country'],
                    user_city: df['user_city'],
                    user_address: df['user_address'],
                    user_sex: df['user_sex'],
                    user_photo: df['user_photo'],
                    user_asset: df['user_asset'],
                    user_balance: df['user_balance'],
                    user_g_name: df['user_g_name'],
                    user_token: df['user_token'],
                    user_r_date: df['user_r_date'].toDate(),
                    user_bob: df['user_bob'],
                    pp: df['pp'],
                    user_last_payment_date: df['user_last_payment_date'].toDate(), recipient_code: df['recipient_code']);


                if(df['user_g_name'].isNotEmpty){
                  //drop user data from group and users
                  FirebaseFirestore.instance.collection("group").doc(df['user_g_name']).get().then((valuew) {
                    var gf=valuew.data()!;
                    setState(() {
                      group=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);
                    });
                  }).whenComplete(() {
                    group?.group_members_uid.remove(FirebaseAuth.instance.currentUser?.uid.toString());
                    FirebaseFirestore.instance.collection("group").doc(df['user_g_name']).update({
                      "group_members_uid":group?.group_members_uid,
                      "group_status":false
                    }).whenComplete(() {
                      FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).delete();
                      FirebaseAuth.instance.currentUser?.delete().whenComplete(() {
                        customSnackBar("User ","deleted successful",Palette.success);
                        Get.offAll(() => LandScreen());

                      });
                    });

                  });

                  print('Tap Settings Item 07');

                }else{
                //drop user details

                }



              });


            }else{
              setState(() {
                loading=false;
              });
              customSnackBar("Account ","is inactive. Please pay the account activation fee to login",Palette.error);
            }
          });
        }on FirebaseAuthException catch(e){
          if(e.code=='user-not-found'){
            // Navigator.pushNamed(context, "/",);
            setState(() {
              loading=false;
            });

            customSnackBar("Account "," not found. Register to proceed",Palette.error);
          }else if(e.code=='wrong-password'){
            setState(() {
              loading=false;
            });
            customSnackBar("Password Error!!"," Wrong password provided",Palette.error);
          }
        }
      }else{
        setState(() {
          loading=false;
        });

        customSnackBar("Password Error!!","Password field must not be empty",Palette.error);
      }
    }else{
      setState(() {
        loading=false;
      });

      customSnackBar("Email Error!!","Enter a valid password",Palette.error);
    }
  }



}