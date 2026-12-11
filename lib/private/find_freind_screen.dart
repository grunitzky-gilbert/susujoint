import 'dart:async';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';
import '../constants/color_constants.dart';
import '../mailer/send_mail.dart';
import '../model/request_model.dart';
import '../model/user_model.dart';
import '../push/send_push.dart';
import '../services/home_provider_private.dart';
import '../theme/palette.dart';
import '../utils/debouncer.dart';
import '../utils/utilities.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;


class pHomePage extends StatefulWidget {
  final user_model user;
  pHomePage({Key? key,required this.user}) ;

  @override
  State createState() => pHomePageState(user: this.user);
}

class pHomePageState extends State<pHomePage> {
  final user_model user;
  pHomePageState({Key? key,required this.user}) ;
  final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
  final ScrollController listScrollController = ScrollController();
  FirebaseAuth auth = FirebaseAuth.instance;
  int _limit = 20;
  int _limitIncrement = 20;
  String _textSearch = "";
  bool isLoading = false;
  String currentUserId="";
  String type_to="";
  // String user_tryp="";
  late HomeProvider homeProvider;
  Debouncer searchDebouncer = Debouncer(milliseconds: 300);
  StreamController<bool> btnClearController = StreamController<bool>();
  TextEditingController searchBarTec = TextEditingController();
  List myFriends=[];
  List myRequest=[];


  @override
  void initState() {
    super.initState();
    homeProvider = context.read<HomeProvider>();
    auth.authStateChanges().listen((User? user)  {
      if (user == null) {
      }
      if (user != null){
        setState(() {
          currentUserId =user.uid.toString();
        });

      }else{
        // back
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
  bool isHeOrSheMyFriend(String uid){
    bool rtype=false;
    FirebaseFirestore.instance.collection("myFriends").doc(FirebaseAuth.instance.currentUser?.uid.toString()).collection("list").where("name",isEqualTo:uid).get().then((valueoo) {
      if(valueoo.docs.isNotEmpty){
        setState(() {
          rtype=true;
        });
      }
    });
    return rtype;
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

    firebaseMessaging.getToken().then((token) {
      print('push token: $token');
      if (token != null) {
        //homeProvider.updateDataFirestore(FirestoreConstants.pathUserCollection, currentUserId, {'pushToken': token});
      }
    }).catchError((err) {
      //Fluttertoast.showToast(msg: err.message.toString());
    });
  }

  void configLocalNotification() {
    AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('app_icon');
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

  Future<void> openDialog() async {
    switch (await showDialog(
        context: context,
        builder: (BuildContext context) {
          return SimpleDialog(
            clipBehavior: Clip.hardEdge,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: EdgeInsets.zero,
            children: <Widget>[
              Container(
                color: ColorConstants.themeColor,
                padding: EdgeInsets.only(bottom: 10, top: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      child: Icon(
                        Icons.exit_to_app,
                        size: 30,
                        color: Colors.white,
                      ),
                      margin: EdgeInsets.only(bottom: 10),
                    ),
                    Text(
                      'Exit app',
                      style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Are you sure to exit app?',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              SimpleDialogOption(
                onPressed: () {
                  Navigator.pop(context, 0);
                },
                child: Row(
                  children: <Widget>[
                    Container(
                      child: Icon(
                        Icons.cancel,
                        color: ColorConstants.primaryColor,
                      ),
                      margin: EdgeInsets.only(right: 10),
                    ),
                    Text(
                      'Cancel',
                      style: TextStyle(color: ColorConstants.primaryColor, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
              SimpleDialogOption(
                onPressed: () {
                  Navigator.pop(context, 1);
                },
                child: Row(
                  children: <Widget>[
                    Container(
                      child: Icon(
                        Icons.check_circle,
                        color: ColorConstants.primaryColor,
                      ),
                      margin: EdgeInsets.only(right: 10),
                    ),
                    Text(
                      'Yes',
                      style: TextStyle(color: ColorConstants.primaryColor, fontWeight: FontWeight.bold),
                    )
                  ],
                ),
              ),
            ],
          );
        })) {
      case 0:
        break;
      case 1:
        exit(0);
    }
  }


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.home,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title: const Text("Find Friends",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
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
                        stream: homeProvider.getStreamFireStore("users", _limit, _textSearch),
                        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
                          if (snapshot.hasData) {
                            if ((snapshot.data?.docs.length ?? 0) > 0) {
                              return ListView.builder(
                                padding: EdgeInsets.all(10),
                                itemBuilder: (context, index) => buildItem(context, snapshot.data?.docs[index]),
                                itemCount: snapshot.data?.docs.length,
                                controller: listScrollController,
                              );
                            } else {
                              return Center(
                                child: Text("No users"),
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
                hintText: 'Search user name',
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
      user_model userChat=user_model.fromSnapshot(document);
      if (userChat.user_email == auth.currentUser?.email) {
        return SizedBox.shrink();
      } else {
        return Container(
          child: TextButton(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Material(
                  child: userChat.user_phone.isNotEmpty
                      ? Image.network(
                    userChat.user_photo,
                    fit: BoxFit.cover,
                    width: 50,
                    height: 50,
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        width: 50,
                        height: 50,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: ColorConstants.themeColor,
                            value: loadingProgress.expectedTotalBytes != null &&
                                loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, object, stackTrace) {
                      return Icon(
                        Icons.account_circle,
                        size: 50,
                        color: ColorConstants.greyColor,
                      );
                    },
                  )
                      : Icon(
                    Icons.account_circle,
                    size: 50,
                    color: ColorConstants.greyColor,
                  ),
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                  clipBehavior: Clip.hardEdge,
                ),
                Flexible(
                  child: Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                          child: Text(
                            '${userChat.user_name}',
                            maxLines: 1,
                            style: TextStyle(color: ColorConstants.primaryColor),
                          ),
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                        ),
                        Container(
                          child: userChat.user_g_name==""?Text(""):Text(
                            'Member of ${userChat.user_g_name}',
                            maxLines: 1,
                            style: TextStyle(color: ColorConstants.primaryColor),
                          ),
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                        ),

                      ],
                    ),
                    margin: EdgeInsets.only(left: 20),
                  ),
                ),

                isHeOrSheMyFriend(userChat.user_name)?Text(""): ElevatedButton(
                  style:ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                  onPressed: () {
                    //verify transaction below
                    FirebaseFirestore.instance.collection('user').doc("Request").collection(userChat.user_email).doc(FirebaseAuth.instance.currentUser!.uid.toString()).get().then((valueRequest) {
                      if(!(valueRequest.exists)){
                        request_model request=request_model(id: FirebaseAuth.instance.currentUser!.uid.toString(), avatar: user.user_photo, name: user.user_name, Date: DateTime.now(), group_name: user.user_g_name);

                        FirebaseFirestore.instance.collection('user').doc("Request").collection(userChat.user_email).doc(FirebaseAuth.instance.currentUser!.uid.toString()).set(request.toJson()).whenComplete(() async {
                          FirebaseFirestore.instance.collection('General').doc("Notification").collection(userChat.user_email).add({
                            "Screen": "friend_request",
                            "message": "You have a new friend request from ${user.user_name}",
                            "time": DateTime.now(),
                          });

                          //notify all users
                          //notify all users
                          final pushmessage=send_user_mail();
                          pushmessage.friendRequest_notification(user.user_name);

                          customSnackBar("Request sent","Freind request sent successfully. Wait for the admin approval.",Palette.success);
                        });
                      }else{
                        customSnackBar("Error sending request","You already sent request to this person",Palette.error);
                      }
                    });
                  },
                  child:Text('Add Friend'),
                )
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
