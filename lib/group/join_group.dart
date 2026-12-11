import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../constants/color_constants.dart';
import '../mailer/send_mail.dart';
import '../model/group_model.dart';
import '../model/request_model.dart';
import '../model/user_model.dart';
import '../push/send_push.dart';
import '../services/home_provider.dart';
import '../theme/palette.dart';
import '../utils/debouncer.dart';
import '../utils/utilities.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;


class joinGroup extends StatefulWidget {
  final user_model user;

  joinGroup({Key? key,required this.user}) ;
  @override
  State createState() => joinGroupState(user:this.user);
}
class joinGroupState extends State<joinGroup> {
  final user_model user;
  joinGroupState({Key? key,required this.user}) ;

  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final ScrollController listScrollController = ScrollController();
  FirebaseAuth auth = FirebaseAuth.instance;

  int _limit = 20;
  int _limitIncrement = 20;
  String _textSearch = "";
  bool isLoading = false;
  String currentUserId="";
  // String user_tryp="";
  late GroupHomeProvider homeProvider;
  Debouncer searchDebouncer = Debouncer(milliseconds: 300);
  StreamController<bool> btnClearController = StreamController<bool>();
  TextEditingController searchBarTec = TextEditingController();
  int position=0;
  late user_model userd;

  @override
  void initState() {
    super.initState();
    homeProvider = context.read<GroupHomeProvider>();
    auth.authStateChanges().listen((User? user)  {
      if (user == null) {
      }
      if (user != null){
        setState(() {
          currentUserId =user.uid.toString();
        });

      }
    });
    registerNotification();
    configLocalNotification();
    listScrollController.addListener(scrollListener);
  }

  @override
  void dispose() {
    super.dispose();
    btnClearController.close();
  }

  void registerNotification() {
    firebaseMessaging.requestPermission();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('onMessage: $message');
      if (message.notification != null) {
        showNotification(message.notification!);
      }
      return;
    });

    //firebaseMessaging.getToken().then((token) {
      //print('push token: $token');
     // if (token != null) {
        //homeProvider.updateDataFirestore(FirestoreConstants.pathUserCollection, currentUserId, {'pushToken': token});
     // }
   // }).catchError((err) {
      //Fluttertoast.showToast(msg: err.message.toString());
   // });
  }

  void configLocalNotification() {
    AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid, iOS:null);
    flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  void scrollListener() {
    if (listScrollController.offset >= listScrollController.position.maxScrollExtent &&
        !listScrollController.position.outOfRange) {
      setState(() {
        _limit += _limitIncrement;
      });
    }
  }


  void showNotification(RemoteNotification remoteNotification) async {
    AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
      Platform.isAndroid ? 'susujoints.com.susujoints' : 'susujoints.com.susujoints',
      'SUSUJOINTS',
      playSound: true,
      enableVibration: true,
      importance: Importance.max,
      priority: Priority.high,
    );
    //IOSNotificationDetails iOSPlatformChannelSpecifics = IOSNotificationDetails();
    NotificationDetails platformChannelSpecifics = NotificationDetails(android: androidPlatformChannelSpecifics, iOS: null);

    print(remoteNotification);

    await flutterLocalNotificationsPlugin.show(
      0,
      remoteNotification.title,
      remoteNotification.body,
      platformChannelSpecifics,
      payload: null,
    );
  }
  Future<bool> onBackPress() {
  return Future.value(true);
  }


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title:  Text("Groups",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
        //actions: <Widget>[buildPopupMenu()],
      ),
      body: Padding(
        padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
        child: Container(
          width:kIsWeb? size.width*0.8:size.width,
          child: WillPopScope(
            child: Stack(
              children:  <Widget>[
                // List
                Column(
                  children: [
                    buildSearchBar(),
                    Expanded(
                      child: StreamBuilder<QuerySnapshot>(
                        stream: homeProvider.getStreamFireStore("group", _limit, _textSearch),
                        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                          if (snapshot.hasData) {
                            if ((snapshot.data?.docs.length ?? 0) > 0) {
                              return ListView.builder(
                                padding: EdgeInsets.all(10),
                                itemBuilder: (context, index) =>buildItem(context, snapshot.data?.docs[index]),
                                itemCount: snapshot.data?.docs.length,
                                controller: listScrollController,
                              );
                            } else {
                              return Center(
                                child: Text("No groups found"),
                              );
                            }
                          } else {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Colors.deepPurple,
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),

                // Loading
                Positioned(
                  child: isLoading ? LoadingView() : SizedBox.shrink(),
                )
              ],
            ),
            onWillPop: onBackPress,
          ),
        ),
      ),
    );
  }

  Widget buildSearchBar() {
    return Container(
      height: 40,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.search, color: ColorConstants.greyColor, size: 20),
          SizedBox(width: 5),
          Expanded(
            child: TextFormField(
              textInputAction: TextInputAction.search,
              controller: searchBarTec,
              onChanged: (value) {
                searchDebouncer.run(() {
                  if (value.isNotEmpty) {
                    btnClearController.add(true);
                    setState(() {
                      _textSearch = value;
                    });
                  } else {
                    btnClearController.add(false);
                    setState(() {
                      _textSearch = "";
                    });
                  }
                });
              },
              decoration: InputDecoration.collapsed(
                hintText: 'what is the group\'s name?',
                hintStyle: TextStyle(fontSize: 13, color: ColorConstants.greyColor),
              ),
              style: TextStyle(fontSize: 13),
            ),
          ),
          StreamBuilder<bool>(
              stream: btnClearController.stream,
              builder: (context, snapshot) {
                return snapshot.data == true
                    ? GestureDetector(
                    onTap: () {
                      searchBarTec.clear();
                      btnClearController.add(false);
                      setState(() {
                        _textSearch = "";
                      });
                    },
                    child: Icon(Icons.clear_rounded, color: ColorConstants.greyColor, size: 20))
                    : SizedBox.shrink();
              }),
        ],
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: ColorConstants.greyColor2,
      ),
      padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
      margin: EdgeInsets.fromLTRB(16, 8, 16, 8),
    );
  }



  Widget buildItem(BuildContext context, DocumentSnapshot? document) {

    if (document != null) {
      group_model userChat=group_model.fromSnapshot(document);
      
      if (userChat.group_name == "") {
        return SizedBox.shrink();
      } else {
        return Container(
          child: TextButton(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Material(
                  child:  Icon(
                    Icons.group,
                    size: 70,
                    color: Colors.deepPurple,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  clipBehavior: Clip.hardEdge,
                ),
                Column(
                  children: [
                    Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Flexible(
                            child:Container(
                              child:Text(
                                'NAME ${userChat.group_name.toUpperCase() } ',
                                maxLines: 1,
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ),

                          Flexible(
                            child:Container(
                              child:Text(
                                'FUNDING TYPE ${userChat.funding_duration.toUpperCase()} ',
                                maxLines: 1,
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ),

                        ],

                      ),
                    ),
                    SizedBox(height: 10,),
                    Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Flexible(
                            child:Container(
                              child:Text(
                                'FUND AMOUNT GHS${userChat.funding_amount} ',
                                maxLines: 1,
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ),

                          Flexible(
                            child:Container(
                              child:Text(
                                'PAYOUT GHS ${int.parse(userChat.funding_amount) * (userChat.g_size)} ',
                                maxLines: 1,
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                          ),

                        ],

                      ),
                    ),
                    SizedBox(height: 10,),
                    Container(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircularPercentIndicator(
                            radius: 45.0,
                            lineWidth: 4.0,
                            percent:(userChat.group_members_uid.length/userChat.g_size) ,
                            center: new Text("${userChat.group_members_uid.length} / ${userChat.g_size}"),
                            progressColor: Colors.deepPurple,
                          ),

                          //join button
                          ElevatedButton(
                            style:ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                            onPressed: () {
                              //verify transaction below
                              if(user.user_g_name.isEmpty){
                                if(userChat.group_members_uid.length<userChat.g_size){
                                  FirebaseFirestore.instance.collection('group').doc("Request").collection(userChat.group_name).doc(FirebaseAuth.instance.currentUser!.uid.toString()).get().then((valueRequest) async {
                                    if(!(valueRequest.exists)){
                                      request_model request=request_model(id: FirebaseAuth.instance.currentUser!.uid.toString(), avatar: user.user_photo, name: user.user_name, Date: DateTime.now(), group_name: userChat.group_name);
                                      FirebaseFirestore.instance.collection('group').doc("Request").collection(userChat.group_name).doc(FirebaseAuth.instance.currentUser!.uid.toString()).set(request.toJson()).whenComplete(() {
                                      });

                                      //notify all users
                                      final pushmessage=send_user_mail();
                                      pushmessage.send_user_group_request_notification(userChat.group_admin_email);


                                      customSnackBar("Request sent","You have successfully sent request to join this group. Wait for the admin approval.",Palette.success);


                                    }else{
                                      customSnackBar("Error joining this group","You already sent request to this group",Palette.error);

                                    }
                                  });

                                }else{
                                  customSnackBar("Error joining this group","This group is full",Palette.error);
                                }
                              }else{
                                customSnackBar("Error joining this group","You are already in a group",Palette.error);
                              }

                            },
                            child:Text('JOIN'),
                          )

                        ],

                      ),
                    ),

                  ],
                ),

              ],
            ),
            onPressed: () {
              if (Utilities.isKeyboardShowing()) {
                Utilities.closeKeyboard(context);
              }

            },
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all<Color>(ColorConstants.greyColor2),
              shape: MaterialStateProperty.all<OutlinedBorder>(
                RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
          ),
          margin: EdgeInsets.only(bottom: 10, left: 5, right: 5),
        );
      }
    } else {
      return SizedBox.shrink();
    }
  }
}
