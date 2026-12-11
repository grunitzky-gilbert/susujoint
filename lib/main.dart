import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:susujoints/services/Gnotification_provider.dart';
import 'package:susujoints/services/chat_provider.dart';
import 'package:susujoints/services/home_provider.dart';
import 'package:susujoints/services/home_provider_private.dart';
import 'package:susujoints/services/privateChatProvider.dart';
import 'constants/firestore_constants.dart';
import 'doc/app_router.dart';
import '../home/splashScreen.dart';
import 'firebase_options.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'home/dashboardScreen.dart';
import 'model/group_model.dart';
import 'model/user_model.dart';
import 'package:url_strategy/url_strategy.dart';

late AndroidNotificationChannel channel;
bool isFlutterLocalNotificationsInitialized = false;

Future<void> _firebaseMessagingBackgroundHandle(RemoteMessage message) async{

  //await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await setupFlutterNotifications();
  showFlutterNotification(message);
  print('new  ${message.messageId}');

}


Future<void> setupFlutterNotifications() async {
  if (isFlutterLocalNotificationsInitialized) {
    return;
  }
  channel = const AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    description:
    'This channel is used for important notifications.', // description
    importance: Importance.high,
  );

  flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  /// Create an Android Notification Channel.
  ///
  /// We use this channel in the `AndroidManifest.xml` file to override the
  /// default FCM channel to enable heads up notifications.
  await flutterLocalNotificationsPlugin?.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  /// Update the iOS foreground notification presentation options to allow
  /// heads up notifications.
  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
  isFlutterLocalNotificationsInitialized = true;
}
FirebaseMessaging messaging=FirebaseMessaging.instance;
 notificationSettings() async{
 NotificationSettings settings=await messaging.requestPermission(
   alert: true,
   announcement: false,
   badge: true,
   carPlay: false,
   criticalAlert: false,
   provisional: false,
   sound: true,


 );
 if(settings.authorizationStatus==AuthorizationStatus.authorized){
   //customSnackBar("Notification permission","allowed",Palette.success);

 }else if(settings.authorizationStatus==AuthorizationStatus.provisional){
   //customSnackBar("Notification error","Please allow notification permission for this to stay updated with your group mate and trend",Palette.error);
 }else {
   //customSnackBar("Notification error","Please allow notification permission for this to stay updated with your group mate and trend",Palette.error);
 }
}
void showFlutterNotification(RemoteMessage message) {
  RemoteNotification? notification = message.notification;
  AndroidNotification? android = message.notification?.android;
  if (notification != null && android != null && !kIsWeb) {
    flutterLocalNotificationsPlugin?.show(
      notification.hashCode,
      notification.title,
      notification.body,
      NotificationDetails(
        android: AndroidNotificationDetails(
          channel.id,
          channel.name,
          channelDescription: channel.description,
          // TODO add a proper drawable resource to android, for now using
          //      one that already exists in example app.
          icon: '@mipmap/ic_launcher',
        ),
      ),
    );
  }
}

FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin;
final GlobalKey<NavigatorState> navigatorKey = new GlobalKey<NavigatorState>();


 Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb){
    await Firebase.initializeApp();
  }else{
    await Firebase.initializeApp(
      options:DefaultFirebaseOptions.currentPlatform,
    );
  }

  // Set the background messaging handler early on, as a named top-level function
  notificationSettings();
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandle);
  if (!kIsWeb) {
    await setupFlutterNotifications();
    //MobileAds.instance.initialize();
  }

  SharedPreferences prefs = await SharedPreferences.getInstance();
  setPathUrlStrategy();
  runApp( MyApp(prefs: prefs));
}

class MyApp extends StatefulWidget {
  final SharedPreferences prefs;
  MyApp({required this.prefs,super.key});
  @override
  State<MyApp> createState() => _MyAppState(prefs: this.prefs);
}

class _MyAppState extends State<MyApp> {
  final SharedPreferences prefs;
  _MyAppState({required this.prefs});
  String? title,avatar,content;

  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseStorage firebaseStorage = FirebaseStorage.instance;

  @override
  void initState() {

    FirebaseMessaging.onMessage.listen((event) {
      if(event.notification !=null){
        showFlutterNotification(event);
        setState(() {
          title=event.notification!.title;
          content=event.notification!.body;
        });
      }

    });

    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      if(event.notification !=null){

        FirebaseAuth.instance.authStateChanges().listen((event) async {
          if(event?.uid !=null){
            user_model? user;
            group_model? group;
            SharedPreferences  prefs=await SharedPreferences.getInstance();

            FirebaseFirestore.instance.collection("users").doc(event?.uid).get().then((value) {
              prefs.setString(FirestoreConstants.id, event!.uid);
              prefs.setString(FirestoreConstants.nickname, value['user_name']);
              prefs.setString(FirestoreConstants.photoUrl, value['user_photo']);
              var df = value.data()!;
              setState(() {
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
              });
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
          }
        });
        setState(() {
          title=event.notification!.title;
          content=event.notification!.body;
        });
      }
    });
    super.initState();

  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    return MultiProvider(
        providers: [
          Provider<GroupHomeProvider>(
            create: (_) => GroupHomeProvider(
              firebaseFirestore: this.firebaseFirestore,
            ),
          ),
          Provider<ChatProvider>(
            create: (_) => ChatProvider(
              firebaseFirestore: this.firebaseFirestore,
              firebaseStorage: this.firebaseStorage,
            ),
          ),
          Provider<HomeProvider>(
            create: (_) => HomeProvider(
              firebaseFirestore: this.firebaseFirestore,
            ),
          ),
          Provider<privateChatProvider>(
            create: (_) => privateChatProvider(
              firebaseFirestore: this.firebaseFirestore,
              firebaseStorage: this.firebaseStorage,
            ),
          ),
          Provider<GnotificationProvider>(
            create: (_) => GnotificationProvider(
              firebaseFirestore: this.firebaseFirestore,
            ),
          ),
        ],

        child: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Susujoints',
          theme: ThemeData(
            primaryColor: Colors.deepPurple,
            brightness: Brightness.light,
          ),
           onGenerateRoute: AppRouter.onGenerateRoute,
          initialRoute: splash.routeName,
        )


    );
  }
}



