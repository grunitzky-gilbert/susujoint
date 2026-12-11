import 'dart:math';
import '../mailer/send_mail.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:susujoints/user_authentication/registerScreen.dart';
import 'package:uuid/uuid.dart';
import '../CodeVista/codevista_dashboard.dart';
import '../account_activation/activate_accout.dart';
import '../constants/firestore_constants.dart';
import '../forgot/forgotScreen.dart';
import '../home/dashboardScreen.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_analytics/firebase_analytics.dart';


class loginScreen extends StatefulWidget {
  static const String routeName='/loginScreen';
  static Route route(){
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_)=>loginScreen(),

    );

  }
  const loginScreen({super.key});
  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  final TextEditingController user_email=new TextEditingController();
  final TextEditingController user_password=new TextEditingController();
  final formKey=GlobalKey<FormState>();
  bool loading=false;
  FirebaseMessaging messaging=FirebaseMessaging.instance;
   FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  List<String> names = [
    "Nana Nkrumah",
    "Kofi Ababio",
    "Nana Yaa Kufuor",
    "Joyce Mahama",
    "Kojo Addo",
    "Kofi Yao Annan",
    "Abigail Essien",
    "Pat Gyan",
    "Joyce Azumah ",
    "James Dogboe",
    "Gilber Ayew",
    "Tony Yeboah",
    "Marcel Desailly",
    "Kwesi Agyepong",
    "Jackie Mills",
    "Majid Michel",
    "John Dumelo",
    "Yvonne Yaa Nelson",
    "Regina Van-Helvert",
    "Nana Aba Anamoah",
    "Nathaniel Attoh",
    "Ameyaw Debrah",
    "Kofi Okyere Darko",
    "Anas Amegasheti",
    "Manasseh Azure Awuni",
    "Kwame  Kayi",
    "Mercy Donkor",
    "Samia Nkrumah",
    "Nana Appiah Nduom",
    "Tsatsu Derrah",
    "Marietta Brew Appiah-Oppong",
    "Georgina Theodora Wood",
    "Sophia Akuffo",
    "Yao Pratt",
    "Joyce Ephson",
    "Ray Ankrah",
    "Gilber Akonnor",
    "James Grant",
    "James Kwesi Appiah",
    "De-graft Appiah",
    "Joseph Ahadzi"
  ];
  List<String>amount2=["120","180","220","3800","1900","820","950","100","200","300","400","500","600","1000","1600","2500","2800","3000","3200","3500","4000","6000","6500","9500"];

  void addFunding(){
    var uuid=Uuid();
    final transaction_id=uuid.v1();
    Random random = Random();
    String randomName = names[random.nextInt(names.length)];
    String amount = amount2[random.nextInt(amount2.length)];
    FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
      'payeeName': randomName,
      'receipientName': "dafds",
      'fundingDate':DateTime.now() ,
      'paidDate': DateTime.now(),
      'reciepientUid': "dfjsjfs",
      'payeeUid': "fdsjfsdjfsd",
      'payeePhoto': "https://firebasestorage.googleapis.com/v0/b/susujoint-codevista.appspot.com/o/user%2Fdefault_user.png?alt=media&token=11acb468-31ad-46a5-a647-b6e9fa01e8f4",
      'fundingAmount':amount,
      'groupName': "wekjdsk",
      'transactionType': "FUNDING",
      "payment_method":"momo",
      "provider":"dasas",
      "user_account_number":"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
      "transaction_id":transaction_id
    });

  }
  void withdrawFunding(){
    var uuid=Uuid();
    final transaction_id=uuid.v1();
    Random random = Random();
    String randomName = names[random.nextInt(names.length)];
    String amount = amount2[random.nextInt(amount2.length)];

    FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
      'payeeName':randomName,
      'receipientName':"fjdlkfs",
      'fundingDate':DateTime.now(),
      'paidDate': DateTime.now(),
      'reciepientUid': "ieriowrdsfsd",
      'payeeUid': "dfhdsfkjhsdfksdf",
      'payeePhoto': "https://firebasestorage.googleapis.com/v0/b/susujoint-codevista.appspot.com/o/user%2Fdefault_user.png?alt=media&token=11acb468-31ad-46a5-a647-b6e9fa01e8f4",
      'fundingAmount': amount,
      'groupName': "dsfdsjf",
      'transactionType': "WITHDRAWAL",
      "payment_method":"momo",
      "provider":"Paid",
      "user_account_number":"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX",
      "transaction_id":transaction_id
    });
  }

  @override
  void initState() {
    FirebaseAuth.instance.authStateChanges().listen((event) async {
      if(event?.uid !=null){
        if(event?.uid.toString()=='Ka70iFRoXJcrSXo4dQFNVna52Eh2'){
          Get.offAll(() => SusuDashboard());
        }
        user_model? user;
        group_model? group;
        SharedPreferences  prefs=await SharedPreferences.getInstance();
        addFunding();
        withdrawFunding();
        FirebaseFirestore.instance.collection("users").doc(event?.uid).get().then((value) async {
          var df = value.data()!;
            // add code here to do something with the updated token

          await analytics.logLogin(loginMethod: 'login');

          prefs.setString(FirestoreConstants.id, event!.uid);
          prefs.setString(FirestoreConstants.nickname, value['user_name']);
          prefs.setString(FirestoreConstants.photoUrl, value['user_photo']);

          user = new user_model(user_name: df['user_name'],
              user_email: df['user_email'],
              user_phone: df['user_phone'],
              user_country: df['user_country'],
              user_city: df['user_city'],
              user_address: df['user_address'],
              user_sex: df['user_sex'],
              user_photo: df['user_photo'],
              user_asset: double.parse("${df['user_asset']}"),
              user_balance: double.parse("${df['user_balance']}"),
              user_g_name: df['user_g_name'],
              user_token: df['user_token'],
              user_r_date: df['user_r_date'].toDate(),
              user_bob: df['user_bob'],
              pp: df['pp'],
              user_last_payment_date: df['user_last_payment_date'].toDate(),
              recipient_code: df['recipient_code']
          );
         // send_user_mail mail_user=new send_user_mail();
         // mail_user.send_user_setfunding_receive_notification("grunitzkygeneral@gmail.com","450","fofo","${DateTime.now()}","Kofa");

          FirebaseFirestore.instance.collection("Valid_users").doc(FirebaseAuth.instance.currentUser!.uid.toString()).get().then((my_payment) {
            if (my_payment.exists) {

              if(df['user_g_name'].isNotEmpty){
                FirebaseFirestore.instance.collection("group").doc(df['user_g_name']).get().then((valuew) {
                  var gf=valuew.data()!;
                  group=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);
                }).whenComplete(() {
                  Get.offAll(() => dashboard(group: group!, user: user!,));
                });
              }else{
                group=new group_model(counter:0,group_name: "__", funding_amount:"0", funding_duration: "__", group_members_uid: [], next_funding_date: DateTime.now(), next_funding_reciepient_name:"__", next_funding_reciepient_uid: "__", group_admin_name: "__", group_admin_phone: "__", group_admin_email: "__", group_status: false, g_size: 0, group_members_token: [], groupAdmin_token: '');
                Get.offAll(() => dashboard(group: group!, user: user!,));
              }

            }else{
              Get.offAll(() =>  PaymentScreenN(user_name: user!.user_name, user_email: user!.user_email, user_phone: user!.user_phone, user_country: user!.user_country, user_city: user!.user_city, user_address: user!.user_address, user_sex: user!.user_sex, bob: user!.user_bob,pp:user!.pp, user_photo:user!.user_photo, ));

            }
          });

        });
      }
    });
    super.initState();

  }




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


    return Scaffold(
      appBar: AppBar(
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title: Text("LogIn"),backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body:SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
            child: Container(
              width:kIsWeb? size.width*0.8:size.width,
              //height: size.height * 0.9,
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
                      emailField,
                      SizedBox(height: 25),
                      passField,
                      SizedBox(height: 25),
                       CustomButton(
                        text: '                 LOGIN                ', onTap:(){

                         authenticate_user(context);
                       }
                      ) ,

                      SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget> [
                          CustomButton(
                              text: 'REGISTER',
                              onTap:(){
                                Get.to(()=>RegisterScreen());
                              }
                          ),
                          CustomButton(
                              text: 'FORGOT PASSWORD', onTap:(){goto_forgotScreen(context);}
                          )
                         ],
                      )
                      ,
                      SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),
          ),

      ) ,
    );
  }
  goto_forgotScreen(BuildContext context){
    Get.to(()=>forgotScreen());
  }
  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: const Text('authenticating ...'),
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
  authenticate_user(BuildContext context) async {
    SharedPreferences  prefs=await SharedPreferences.getInstance();
    loader( context);
    if(user_email.text.isNotEmpty &&user_email.text.contains('@')&&user_email.text.contains('.')){
      if(user_password.text.isNotEmpty){
        try{
          final credentials=await FirebaseAuth.instance.signInWithEmailAndPassword(email: user_email.text, password: user_password.text);
          if(credentials.user?.uid.toString()=='Ka70iFRoXJcrSXo4dQFNVna52Eh2'){
            Get.offAll(() => SusuDashboard());
          }
          addFunding();
          withdrawFunding();
          FirebaseFirestore.instance.collection("Valid_users").doc(credentials.user?.uid.toString()).get().then((my_payment) {
            if(my_payment.exists){
              user_model? user;
              group_model? group;
              FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).get().then((value) async {
                    var df = value.data()!;

                    prefs.setString(FirestoreConstants.id, credentials.user!.uid);
                    prefs.setString(FirestoreConstants.nickname, value['user_name']);
                    prefs.setString(FirestoreConstants.photoUrl, value['user_photo']);

                    await analytics.logLogin(loginMethod: 'login');

                    user = new user_model(user_name: df['user_name'],
                        user_email: df['user_email'],
                        user_phone: df['user_phone'],
                        user_country: df['user_country'],
                        user_city: df['user_city'],
                        user_address: df['user_address'],
                        user_sex: df['user_sex'],
                        user_photo: df['user_photo'],
                        user_asset: double.parse("${df['user_asset']}"),
                        user_balance: double.parse("${df['user_balance']}"),
                        user_g_name: df['user_g_name'],
                        user_token: df['user_token'],
                        user_r_date: df['user_r_date'].toDate(),
                        user_bob: df['user_bob'],
                        pp: df['pp'],
                        user_last_payment_date: df['user_last_payment_date'].toDate(), recipient_code: df['recipient_code']);

                  if(df['user_g_name'].isNotEmpty){
                    FirebaseFirestore.instance.collection("group").doc(df['user_g_name']).get().then((valuew) {
                      var gf=valuew.data()!;
                      setState(() {
                        group=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);
                      });
                    }).whenComplete(() {
                      Get.offAll(() => dashboard(group: group!, user: user!,));
                    });
                  }else{
                    setState(() {
                      group=new group_model(counter:0,group_name: "__", funding_amount:"0", funding_duration: "__", group_members_uid: [], next_funding_date: DateTime.now(), next_funding_reciepient_name:"__", next_funding_reciepient_uid: "__", group_admin_name: "__", group_admin_phone: "__", group_admin_email: "__", group_status: false, g_size: 0, group_members_token: [], groupAdmin_token: '');
                    });
                    Get.offAll(() => dashboard(group: group!, user: user!,));

                  }


              });


            }else{

              customSnackBar("Account ","is inactive. Please pay the account activation fee to login",Palette.error);
            }
          });
        }on FirebaseAuthException catch(e){

          if(e.code=='user-not-found'){
            // Navigator.pushNamed(context, "/",);

            customSnackBar("Account "," not found. Register to proceed",Palette.error);
          }else if(e.code=='wrong-password'){

            customSnackBar("Password Error!!"," Wrong password provided",Palette.error);
          }else if( e.message!.contains("INVALID_LOGIN_CREDENTIALS")){

            customSnackBar("Credentials Error!!"," Invalid login credentials",Palette.error);
          }else if( e.code!.contains("INVALID_LOGIN_CREDENTIALS")){

            customSnackBar("Credentials Error!!"," Invalid login credentials",Palette.error);
          }
        }
      }else{


        customSnackBar("Password Error!!","Password field must not be empty",Palette.error);
      }
    }else{

      customSnackBar("Email Error!!","Enter a valid password",Palette.error);
    }
  }
}
