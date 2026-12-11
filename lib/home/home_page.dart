import 'package:badges/badges.dart' as bb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:susujoints/group/join_group.dart';
import 'package:susujoints/theme/colors.dart';
import 'package:susujoints/widget/service_box.dart';
import 'package:susujoints/widget/avatar_image.dart';
import 'package:susujoints/widget/balance_card.dart';
import 'package:susujoints/widget/transaction_item.dart';
import 'package:susujoints/widget/user_box.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../FUNDERS/funders.dart';
import '../GeneralNotification/g_notification_screen.dart';
import '../constants/kamame.dart';
import '../fund/f_opt.dart';
import '../fund/f_pin.dart';
import '../fund/funding_screen.dart';
import '../fund/fundingannes.dart';
import '../fundingList/fundingListScreen.dart';
import '../group/create_group.dart';
import '../group/request.dart';
import '../inbox/inboxhome.dart';
import '../model/group_model.dart';
import '../model/transaction_model.dart';
import '../model/user_card.dart';
import '../model/user_model.dart';
import '../private/find_freind_screen.dart';
import '../private/private_chat_screen.dart';
import '../rewardPlatform/rewardProgram.dart';
import '../theme/palette.dart';
import '../widget/asset_widget.dart';
import '../widget/creategroup.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import '../widget/susucoinsCard.dart';
import '../widget/user_group_info.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import '../mailer/send_mail.dart';

import '../withdrawal/asset_swap_screen.dart';
import '../withdrawal/withdraw_screen.dart';

class HomePage extends StatefulWidget {
  final group_model group;
  final user_model user;
   HomePage({Key? key, required this.group,required this.user}) : super(key: key);
  @override
  _HomePageState createState() => _HomePageState(group: this.group, user: this.user);
}

class _HomePageState extends State<HomePage> {
  final group_model group;
  final user_model user;
 String provider="";
 String user_account_number="";
 String method="";
 _HomePageState({Key? key, required this.group,required this.user}) ;
 bool isLoading=false;
 //var recentUsers=[];
 //getting users here
 late card_model weekhouse;
 List<user_model> group_members=[];
 var request_counter=0;
 bool admin=false;
 var group_message_counter=0;
 var g_counter=0;
 double _coins=0.0;
  int payment_position=0;
  int funding_counter=0;
  String name="";
  String nId="";
  String nEmail="";
  late user_model mUsers;
  var transaction_id="";
  late user_model mUserBene;

  dosomeSettings(){
    var uuid=Uuid();
    setState(() {
      transaction_id=uuid.v1();
    });
   FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").doc(group.next_funding_reciepient_uid).get().then((payment_position_counter) {
     setState(() {
       payment_position=payment_position_counter['position'];
     });
     if(payment_position_counter['position']==group.g_size && group.counter+1>group.g_size-1){
       FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").where("position",isEqualTo:1).get().then((next_receiver) {
         var myDb=next_receiver.docs.first.data();
         setState(() {
           name=myDb['name'];
           nId=myDb['id'];
           nEmail=myDb['email'];
         });
       });
     }else{
       if(payment_position_counter['position']<group.g_size){
         FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").where("position",isEqualTo:payment_position_counter['position']+1).get().then((next_receiver) {
           var myDb=next_receiver.docs.first.data();
           setState(() {
             name=myDb['name'];
             nId=myDb['user_id'];
             nEmail=myDb['email'];
           });
         });
       }

     }

   });
   FirebaseFirestore.instance.collection("users").doc(group.next_funding_reciepient_uid).get().then((valueMM) {
     var df = valueMM.data()!;
     mUsers = new user_model(user_name: df['user_name'],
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
   });
 }

   getCurrentBeneficiary(String receiver_id ) {
   FirebaseFirestore.instance.collection("users").doc(receiver_id).get().then((valueMM) {
     var df = valueMM.data()!;
      mUserBene = new user_model(user_name: df['user_name'],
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
   });
 }

 @override
 void initState() {
   FirebaseFirestore.instance.collection("user_payment_method").doc(FirebaseAuth.instance.currentUser!.uid.toString()).get().then((sank) {
     var pf=sank.data()!;

     if(pf['payment_method']=="momo"){
       setState(() {
         method="momo";
         provider=pf['provider'];
         user_account_number=pf['user_account_number'];
       });
       //make a call to momo payment function

     }

     if(pf['payment_method']=="card"){
       var cdd=pf['user_card'];
       setState(() {
         method="card";
         provider="card";
         user_account_number=cdd['cardNumber'];
         weekhouse=card_model(cardNumber: cdd['cardNumber'] ,expiryDate: cdd['expiryDate'], cardHolderName: cdd['cardHolderName'], cvvCode: cdd['cvvCode']);
       });
     }


   });
   if(group.group_admin_email==user.user_email){
     FirebaseFirestore.instance.collection('group').doc("Request").collection(group.group_name).get().then((my_requests) {
        setState(() {
          admin=true;
          request_counter=my_requests.size;
        });
     });
   }

   FirebaseFirestore.instance.collection('inbox').doc(FirebaseAuth.instance.currentUser!.uid.toString()).collection('my_inbox').where("status",isEqualTo: false ).get().then((private_message) {
     setState(() {
       group_message_counter=private_message.size;
     });
   });
   FirebaseFirestore.instance.collection('General').doc("Notification").collection(FirebaseAuth.instance.currentUser!.email.toString()).get().then((general_not_count){
     setState(() {
       g_counter=general_not_count.size;
     });
   });

   FirebaseFirestore.instance.collection("susucoins").doc(FirebaseAuth.instance.currentUser?.uid.toString()).get().then((value) {
     if(value.exists){
       var pf=value.data()!;
       setState(() {
         _coins = pf['susucoins'];
       });
     }

   });
   super.initState();


 }
 @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _buildBody(),
    );
  }

   _buildBody() {
     Size size = MediaQuery.of(context).size;
     return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
        child: Container(
          width:kIsWeb? size.width*0.8:size.width,
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(
                height: 25,
              ),
              user.user_g_name.isNotEmpty? groupInfoItem(counter: group.group_members_uid.length,group_size: group.g_size,group_name: user.user_g_name, funding_amount: group.funding_amount, funding_type: group.funding_duration, current_fund_receipient: group.next_funding_reciepient_name, next_fund_receipent: group.next_funding_date, status: group.group_status?"ACTIVE":"INACTIVE", user: getCurrentBeneficiary(group.next_funding_reciepient_uid)!=null?getCurrentBeneficiary(group.next_funding_reciepient_uid):user,):groupInfoItem(counter: 0,group_size: 0,group_name: "NO RECORD", funding_amount: "0", funding_type: "NO RECORD", current_fund_receipient: "NO RECORD", next_fund_receipent: DateTime.now(), status: group.group_status?"ACTIVE":"INACTIVE", user: user,),
               const SizedBox(
                height: 25,
              ),
              //display row containing creating and joingroup
              user.user_g_name.isEmpty?Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                      onTap: (){Get.to(() =>  createGroupWidget(user: user));},
                      child:CreateroupCard(balance: "CREATE GROUP",)
                  ),
                  GestureDetector(
                      onTap: (){Get.to(() =>  joinGroup(user: user));},
                      child: CreateroupCard(balance: "JOIN GROUP",)
                  )
                ],
              ):SizedBox.shrink(),

              const SizedBox(
                height: 5,
              ),
              //my aaset
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                      onTap: (){Get.to(() =>  xSwapScreen(user: user));},
                      child:assetCard(
                        balance: user.user_asset,
                      )
                  ),
                  GestureDetector(
                      onTap: (){Get.to(() =>  withdrawalScren(user: user));},
                      child: BalanceCard(
                        balance: user.user_balance,
                      )
                  ),


                ],
              ),

              const SizedBox(
                height: 25,
              ),
             /*kIsWeb?SusuCoinsCard(balance:_coins): GestureDetector(
                  onTap: (){Get.to(() =>  AdRewardApp());},
                  child: SusuCoinsCard(balance: _coins,)
              ),*/

              const SizedBox(
                height: 25,
              ),
              _buildServices(),
              const SizedBox(
                height: 25,
              ),
              Container(
                padding: EdgeInsets.only(left: 20),
                alignment: Alignment.centerLeft,
                child: Text(
                  "New Users",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: EdgeInsets.only(left: 15),
                child: _buildRecentUsers(),
              ),
              const SizedBox(
                height: 25,
              ),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 15),
                child: _buildTransactionTitle(),
              ),
              const SizedBox(
                height: 15,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5),
                child: _buildTransanctions(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  _buildHeader() {
    return Container(
      height: 130,
      padding: EdgeInsets.only(left: 20, right: 20, top: 35),
      decoration: BoxDecoration(
        color: AppColor.appBgColor,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: .5,
            spreadRadius: .5,
            offset: Offset(0, 1),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AvatarImage(user.user_photo, isSVG: false, width: 35, height: 35),
          const SizedBox(
            width: 15,
          ),
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello ${user.user_name}",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Welcome Back!",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            width: 15,
          ),
          _buildNotification(),
          const SizedBox(
            width: 5,
          ),
          admin?_buildRequestNotification():SizedBox.shrink(),
          const SizedBox(
            width: 5,
          ),
          _privateNotification(),
        ],
      ),
    );
  }

  Widget _buildNotification() {
    return GestureDetector(
      onTap: (){
        Get.to(() =>  generalNScreen(user: user,));
      },
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(1, 1), // changes position of shadow
            ),
          ],
        ),
        child: bb.Badge(
          position: bb.BadgePosition.topEnd(top: -5, end: 2),
          badgeContent: Text(
            '${g_counter}',
            style: TextStyle(color: Colors.white),
          ),
          child: Icon(Icons.notifications_rounded),
        ),
      ),
    );
  }

  Widget _privateNotification() {
    return GestureDetector(
      onTap: (){
        Get.to(() =>  InboxMain(group: group, user: user,));
      },
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(1, 1), // changes position of shadow
            ),
          ],
        ),
        child: bb.Badge(
          position: bb.BadgePosition.topEnd(top: -5, end: 2),
          badgeContent: Text(
            '${group_message_counter}',
            style: TextStyle(color: Colors.white),
          ),
          child: Icon(Icons.messenger),
        ),
      ),
    );
  }

  //request_screen
  Widget _buildRequestNotification() {
    return GestureDetector(
      onTap: (){
        Get.to(() =>  RequestScreen(group: group,user:user));
      },
      child: Container(
        padding: EdgeInsets.all(5),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 1,
              offset: Offset(1, 1), // changes position of shadow
            ),
          ],
        ),
        child: bb.Badge(
          position: bb.BadgePosition.topEnd(top: -5, end: 2),
          badgeContent: Text(
            '${request_counter}',
            style: TextStyle(color: Colors.white),
          ),
          child: Icon(Icons.account_box),
        ),
      ),
    );
  }


  Widget _buildTransactionTitle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Transactions",
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "Type",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        Icon(Icons.expand_more_rounded),
      ],
    );
  }

  Future<void> _showAlertDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: Text('Please wait..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    ).then((_) {
      if (isLoading==false) {
        Navigator.of(context).pop();
      }
    });
  }
  Widget _buildServices() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const SizedBox(
          width: 5,
        ),
        Expanded(
          child: GestureDetector(
            onTap: (){
              // 1. show loading
              if(FirebaseAuth.instance.currentUser!.uid.toString()!=group.next_funding_reciepient_uid){
                showDialogWithRadioButtons(context);
              }else{
                customSnackBar("Sorry","You can't fund yourself. You the current beneficiary.You will only be funded by members",Palette.error);
              }

            },
            child: ServiceBox(
              title: "FUND",
              icon: Icons.savings,
              bgColor: AppColor.green,
            ),
          ),
        ),
        const SizedBox(
          width: 15,
        ),
        Expanded(
          child: GestureDetector(
            onTap:(){Get.to(() =>  withdrawalScren(user: user));},
            child: ServiceBox(
              title: "WITHDRAW",
              icon: Icons.monetization_on_sharp,
              bgColor: AppColor.yellow,
            ),
          ),
        ),
        const SizedBox(
          width: 15,
        ),

        Expanded(
          child: GestureDetector(
            onTap:(){Get.to(() =>  fundingListScreen(group: group));},
            child: ServiceBox(
              title: "LIST",
              icon: Icons.list_alt,
              bgColor: AppColor.yellow,
            ),
          ),
        ),
        const SizedBox(
          width: 15,
        ),

        user.user_g_name.isNotEmpty && group.next_funding_reciepient_uid==FirebaseAuth.instance.currentUser!.uid.toString()?  Expanded(
          child: GestureDetector(
            onTap:(){Get.to(() =>  myFounderScreen(group: group));},
            child: ServiceBox(
              title: "VIEW FUNDING",
              icon: Icons.list_alt,
              bgColor: AppColor.purple,
            ),
          ),
        ): SizedBox.shrink(),
        const SizedBox(
          width: 10,
        ),

      ],
    );
  }

  Widget _buildRecentUsers() {
    return StreamBuilder<QuerySnapshot>(
         stream:FirebaseFirestore.instance.collection("users").orderBy("user_r_date",descending: true).limit(20).snapshots(),
         builder: (context,snapshot){
           if(snapshot.hasError){
             return Text(snapshot.error.toString());
           }
           if(!(snapshot.hasData)){
             return LoadingView();
           }
           var usersa = snapshot.data!.docs.map(
                 (e) => Padding(
               padding: const EdgeInsets.only(right: 15),
               child: GestureDetector(
                   onTap: (){ PrivateChatPage(peerId:  e.reference.id, peerAvatar: user_model.fromSnapshot(e).user_photo, peerNickname: user_model.fromSnapshot(e).user_name);},
                   child: UserBox(user: user_model.fromSnapshot(e)))),
           );
           return SingleChildScrollView(
             padding: EdgeInsets.only(bottom: 5),
             scrollDirection: Axis.horizontal,
               child: Row(
                 children: [
                   Padding(padding: const EdgeInsets.only(right: 15), child: _buildSearchBox(),),
                   ...usersa
                 ],
               ),
           );
         }
     );

  }

  Widget _buildSearchBox() {
    return GestureDetector(
      onTap:(){  Get.to(() =>pHomePage(user: user,));},
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.search),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            "Find Friends",
            style: TextStyle(fontWeight: FontWeight.w500),
          )
        ],
      ),
    );
  }

  void showDialogWithRadioButtons(BuildContext context) {
    String selectedValue = '';
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Select an option'),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    title: Text('Fund from Susucoins'),
                    leading: Radio(
                      value: 'Option 1',
                      groupValue: selectedValue,
                      onChanged: (value) {
                        if(_coins>=double.parse(group.funding_amount)){
                            selectedValue = value.toString();
                            setState(() {
                              isLoading=true;
                            });
                            isLoading?_showAlertDialog():Navigator.of(context).pop();
                            //this where user can fund from susujoin
                            dosomeSettings();

                            //first check whom the beneficiary is going to be
                            if(group.counter<=(group.g_size-1)){
                              //this is where i will track the current beneficiary
                              FirebaseFirestore.instance.collection("funding").doc(transaction_id).set({
                                'payeeName': user.user_name,
                                'receipientName': group.next_funding_reciepient_name,
                                'fundingDate':group.next_funding_date ,
                                'paidDate': DateTime.now(),
                                'reciepientUid': group.next_funding_reciepient_uid,
                                'payeeUid': FirebaseAuth.instance.currentUser?.uid.toString(),
                                'payeePhoto': user.user_photo,
                                'fundingAmount': group.funding_amount,
                                'groupName': group.group_name,
                                'transactionType': "FUNDING",
                                "payment_method":"momo",
                                "provider":provider,
                                "user_account_number":"xxxxxxxxxxxxxxxxxxxxx",
                                "transaction_id":transaction_id
                              }).whenComplete(() {
                                FirebaseFirestore.instance.collection("users").doc(group.next_funding_reciepient_uid).update({
                                  "user_asset":user.user_asset+ int.parse(group.funding_amount),
                                }).whenComplete(() {
                                  // update current user_last_payment_date DateTime.now()
                                  FirebaseFirestore.instance.collection("users").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({
                                    "user_last_payment_date":group.next_funding_date,
                                  });

                                });
                              });

                              FirebaseFirestore.instance.collection('General').doc("Notification").collection(user.user_name).add({
                                "Screen": "asset",
                                "message": "GHs${group.funding_amount} paid into asset by ${user.user_name}",
                                "time": DateTime.now(),
                              });


                            }


                            if(group.counter+1>=group.g_size-1 ){
                              //this is where i will change the current beneficiary
                              if(group.funding_duration=="WEEKLY"){
                                FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                  "next_funding_reciepient_uid":nId,
                                  "next_funding_reciepient_name":name,
                                  "next_funding_date":DateTime.now().add(Duration(days:7)),
                                  "counter":0,
                                });

                              }
                              if(group.funding_duration=="MONTHLY"){
                                FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                  "next_funding_reciepient_uid":nId,
                                  "next_funding_reciepient_name":name,
                                  "next_funding_date":DateTime.now().add(Duration(days:30)),
                                  "counter":0,

                                });

                              }
                              if(group.funding_duration=="YEARLY"){
                                FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                  "next_funding_reciepient_uid":nId,
                                  "next_funding_reciepient_name":name,
                                  "next_funding_date":DateTime.now().add(Duration(days:365)),
                                  "counter":0,

                                });
                              }


                            }else{
                              FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                                "counter":group.counter+1,
                              });
                            }


                            // send notification
                            //notify all users
                            send_user_mail mail_user=new send_user_mail();
                            mail_user.send_user_funding_receive_notification(user.user_email,group.funding_amount,user.user_name,"${DateTime.now()}","${group.funding_duration} from now");
                            mail_user.send_user_setfunding_receive_notification(mUsers.user_email,group.funding_amount,mUsers.user_name,"${DateTime.now()}","${user.user_name}");
                            FirebaseFirestore.instance.collection("susucoins").doc(FirebaseAuth.instance.currentUser?.uid.toString()).update({"susucoins":_coins-double.parse(group.funding_amount)});

                            FirebaseFirestore.instance.collection("group").doc(group.group_name).get().then((valuew) {
                              group_model? groupN;
                              var gf=valuew.data()!;
                              groupN=new group_model(counter:gf['counter'],group_name: gf['group_name'], funding_amount:gf['funding_amount'], funding_duration: gf['funding_duration'], group_members_uid: gf['group_members_uid'], next_funding_date: gf['next_funding_date'].toDate(), next_funding_reciepient_name: gf['next_funding_reciepient_name'], next_funding_reciepient_uid: gf['next_funding_reciepient_uid'], group_admin_name: gf['group_admin_name'], group_admin_phone: gf['group_admin_phone'], group_admin_email: gf['group_admin_email'], group_status: gf['group_status'], g_size: gf['g_size'], group_members_token:gf['group_members_token'], groupAdmin_token: gf['groupAdmin_token']);
                              customSnackBar("Funding successful","You have successfully funded ${group.next_funding_reciepient_name}",Palette.success);
                              setState(() {
                                isLoading=false;
                              });
                              // Get.offAll(() => dashboard(group: groupN!, user: user!,));
                            });



                        }else{

                          Navigator.of(context).pop();
                          customSnackBar("Funding failed","You susucoins is not enough. Watch more ads or fund from your wallet",Palette.error);

                        }

                      },
                    ),
                  ),
                  ListTile(
                    title: Text('Fund from wallet'),
                    leading: Radio(
                      value: 'Option 2',
                      groupValue: selectedValue,
                      onChanged: (value) {
                        selectedValue = value.toString();
                        setState(() {
                          isLoading=true;
                        });
                        isLoading?_showAlertDialog():Navigator.of(context).pop();
                        // 2. get payment method
                        if(method=="momo"){
                          if(user.user_g_name.isNotEmpty){
                            if(group.group_status){
                              //call momo payment function
                              fund_member(context,user,user_account_number,provider,group);

                            }else{
                              setState(() {
                                isLoading=false;
                              });
                              // Navigator.of(context).pop();
                              customSnackBar("Inactive group!!","Your group is not active. your group,suppose to have ${group.g_size} member to become active",Palette.error);
                            }

                          }else{
                            setState(() {
                              isLoading=false;
                            });
                            // Navigator.of(context).pop();

                            customSnackBar("No group found!!","You are not yet a member of any group",Palette.error);
                          }
                        }


                        if(method=="card"){
                          if(user.user_g_name.isNotEmpty){
                            if(group.group_status){
                              _fetchAccessCodefromServer(weekhouse);
                            }else{
                              setState(() {
                                isLoading=false;
                              });
                              // Navigator.of(context).pop();
                              customSnackBar("No group found!!","You are not yet a member of any group",Palette.error);
                            }

                          }else{
                            setState(() {
                              isLoading=false;
                            });
                            //Navigator.of(context).pop();
                            customSnackBar("No group found!!","You are not yet a member of any group",Palette.error);
                          }

                        }

                      },
                    ),
                  ),
                ],
              );
            },
          ),

        );
      },
    );
  }

  Widget _buildTransanctions() {
    return StreamBuilder<QuerySnapshot>(
        stream:FirebaseFirestore.instance.collection("funding").orderBy("paidDate",descending: true).limit(20).snapshots(),
        builder: (context,snapshot){
          if(snapshot.hasError){
            return Text(snapshot.error.toString());
          }
          if(!(snapshot.hasData)){
            return LoadingView();
          }

         List<transaction_model>transactions =snapshot.data!.docs.map((doc) => transaction_model.fromSnapshot(doc)).toList();
          return Column(
            children: List.generate(
              transactions.length,
                  (index) => TransactionItem(transactions[index]),
            ),
          );

        }
    );

  }
  Future<void> fund_member(BuildContext context,user_model user,String account_number,String provider,group_model group) async {
    final url=Uri.parse("https://api.paystack.co/charge");
    var newprice=(int.parse(group.funding_amount)+0.0) *100;
    var applicable_charge= 0.0195* newprice;

    var uuid=Uuid();
    Map<String,String>headers={'Authorization':'Bearer ${ka_ma_me.gbovialolo}','Content-Type':'application/json'};
    Map data={
      'amount':newprice+applicable_charge,
      'email':user.user_email,
      'currency':'GHS',
      'reference':uuid.v1(),
      "mobile_money": {
        "phone" : account_number,
        "provider" : provider
      }
    };
    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        url,
        headers:headers,
        body:payload
    );
    final Map data3=convert.jsonDecode(response.body);
    if(response.statusCode==200 || response.statusCode==201){
      var accessCode=data3['data'];
      var display=accessCode['display_text'];
      if(accessCode['status']=='pay_offline'){
        //verify transaction screen
        Get.offAll(() =>  fundingScreen(user: user, group: group, display_text: accessCode['display_text'], transaction_id: accessCode['reference'], account_number: account_number, provider: provider,));
      }
      if(accessCode['status']=='send_otp'){
        //opt screen
        Get.offAll(() =>  f_optScreen(user: user, group: group, display_text: accessCode['display_text'], transaction_id: accessCode['reference'], account_number: account_number, provider: provider,));
      }
      if(accessCode['status']=='send_pin'){
        Get.offAll(() =>  f_pinScreen(user: user, group: group, display_text: accessCode['display_text'], transaction_id: accessCode['reference'], account_number: account_number, provider: provider,));
      }
      if(accessCode['status']=='send_birthday'){
        //bob
      }
      if(accessCode['status']!='pay_offline'&& accessCode['status']!='send_otp' && accessCode['status']!='send_pin' && accessCode['status']!='send_birthday'){
        setState(() {
          isLoading=false;
        });

        customSnackBar("Error","Please try again",Palette.error);

      }
    }else{
      setState(() {
        isLoading=false;
      });
      Navigator.of(context).pop();

      customSnackBar("Error","Please try again",Palette.error);
    }
  }
  void _fetchAccessCodefromServer(card_model card) async{

    final url=Uri.parse("https://api.paystack.co/transaction/initialize");
    var uuid=Uuid();
    var rref=uuid.v1().toString();
    double newprice=(int.parse(group.funding_amount)+0.0) *100;
    var applicable_charge=newprice*0.0195;

    Map<String,String>headers={'Authorization':'Bearer ${ka_ma_me.gbovialolo}','Content-Type':'application/json'};
    Map data={
      'amount':newprice+applicable_charge,
      'email':user.user_email,
      'currency':'GHS',
      'reference':rref
      };
    String payload=convert.json.encode(data);
    http.Response response=await http.post(
        url,
        headers:headers,
        body:payload
    );
    if(response.statusCode==200 || response.statusCode==201){
      final Map data3=convert.jsonDecode(response.body);
      var dd=data3['data'];
      Get.offAll(() =>  f_card_method(
        user: user, 
        group: group, 
        display_text: '', 
        reference: dd['reference'], 
        access_code: card.cardNumber, 
        amount: newprice+applicable_charge,));
    }else{
      setState(() {
        isLoading=false;
      });
      customSnackBar("Error","Please try again",Palette.error);
    }

  }
}


