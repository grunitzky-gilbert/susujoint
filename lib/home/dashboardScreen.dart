import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:susujoints/home/home_page.dart';
import 'package:susujoints/theme/colors.dart';
import 'package:susujoints/widget/bottombar_item.dart';
import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as bb;
import 'package:url_launcher/url_launcher.dart';
import '../groupChat/chat_page.dart';
import '../members/my_groupMembers.dart';
import '../model/group_model.dart';
import '../model/user_model.dart';
import '../myTransaction/myTransactionScreen.dart';
import '../settings/settingScreen.dart';
import '../widget/loading_view.dart';
import '../withdrawal/withdraw_screen.dart';

class dashboard extends StatefulWidget {
  group_model? group;
  final user_model user;
  dashboard({Key? key, this.group, required this.user}) : super(key: key);

  @override
  _dashboardState createState() =>
      _dashboardState(group: this.group, user: this.user);
}

class _dashboardState extends State<dashboard> {
  group_model? group;
  final user_model user;
  _dashboardState({Key? key, this.group, required this.user});
  int activeTab = 0;
  List<user_model> group_members = [];
  Widget? screen;
  List<user_model> users = [];
  bool trothing = false;
  var group_message_counter = 0;
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  @override
  void initState() {
    setState(() {
      screen = HomePage(
        group: group!,
        user: user,
      );
    });
    if (user.user_g_name.isNotEmpty) {
      group?.group_members_uid.forEach((element) {
        FirebaseFirestore.instance
            .collection("users")
            .doc(element)
            .get()
            .then((valueMM) {
          var df = valueMM.data()!;
          user_model mUsers = new user_model(
              user_name: df['user_name'],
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
              user_last_payment_date: df['user_last_payment_date'].toDate(),
              recipient_code: df['recipient_code']);
          users.add(mUsers);
        });
      });
    }
    if (user.user_g_name != "") {
      FirebaseFirestore.instance
          .collection("group")
          .doc(user.user_g_name)
          .get()
          .then((valuew) {
        var gf = valuew.data()!;
        setState(() {
          group = new group_model(
              counter: gf['counter'],
              group_name: gf['group_name'],
              funding_amount: gf['funding_amount'],
              funding_duration: gf['funding_duration'],
              group_members_uid: gf['group_members_uid'],
              next_funding_date: gf['next_funding_date'].toDate(),
              next_funding_reciepient_name: gf['next_funding_reciepient_name'],
              next_funding_reciepient_uid: gf['next_funding_reciepient_uid'],
              group_admin_name: gf['group_admin_name'],
              group_admin_phone: gf['group_admin_phone'],
              group_admin_email: gf['group_admin_email'],
              group_status: gf['group_status'],
              g_size: gf['g_size'],
              group_members_token: gf['group_members_token'],
              groupAdmin_token: gf['groupAdmin_token']);
        });
      });
      FirebaseFirestore.instance
          .collection('inbox')
          .doc(group?.group_name)
          .collection('my_inbox')
          .where("viewers",
              arrayContains: FirebaseAuth.instance.currentUser?.uid.toString())
          .get()
          .then((group_message) {
        setState(() {
          group_message_counter = group_message.size;
        });
      });
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Container(
      decoration: BoxDecoration(
        color: AppColor.appBgColor.withOpacity(.95),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        bottomNavigationBar: _buildBottomBar(),
        floatingActionButton: kIsWeb ? null : _buildMidButton(),
        floatingActionButtonLocation:
            FloatingActionButtonLocation.miniCenterDocked,
        body: trothing ? LoadingView() : screen,
      ),
    );
  }

  Widget _buildMidButton() {
    return Container(
      margin: EdgeInsets.only(top: 35),
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColor.bottomBarColor,
      ),
      child: GestureDetector(
        onTap: () async {
          await launchUrl(Uri.parse(
              'https://wa.me/+233546343566?text=I%20need%20help%20with%20susujoint'));
        },
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Colors.deepPurple,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.account_circle,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }

  Future<void> _showAlertDialog() async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          // <-- SEE HERE
          title: const Text('Please wait.. '),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    );
  }

  Widget _buildBottomBar() {
    return Container(
      height: 75,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.bottomBarColor,
        borderRadius: const BorderRadius.only(
          topLeft: const Radius.circular(25),
          topRight: const Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor.withOpacity(0.1),
            blurRadius: .5,
            spreadRadius: .5,
            offset: const Offset(0, 1),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 25, right: 25, top: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            BottomBarItem(
              Icons.home_rounded,
              "HOME",
              isActive: activeTab == 0,
              activeColor: Colors.deepPurple,
              onTap: () {
                setState(() {
                  trothing = true;
                  activeTab = 0;
                  screen = HomePage(
                    group: group!,
                    user: user,
                  );
                  trothing = false;
                });
              },
            ),
            BottomBarItem(
              Icons.wallet,
              "WALLET",
              isActive: activeTab == 1,
              activeColor: Colors.deepPurple,
              onTap: () {
                setState(() {
                  trothing = true;
                  activeTab = 1;
                  screen = withdrawalScren(
                    user: user,
                  );
                  trothing = false;
                });
              },
            ),
            BottomBarItem(
              Icons.insert_chart_rounded,
              "TRANSACTIONS",
              isActive: activeTab == 2,
              activeColor: Colors.deepPurple,
              onTap: () {
                setState(() {
                  trothing = true;
                  activeTab = 2;
                  screen = const myTransactionScreen();
                  trothing = false;
                });
              },
            ),
            bb.Badge(
              position: bb.BadgePosition.topEnd(top: -5, end: 2),
              badgeContent: Text(
                '${group_message_counter}',
                style: const TextStyle(color: Colors.white),
              ),
              child: BottomBarItem(
                Icons.messenger,
                "GROUP CHAT",
                isActive: activeTab == 3,
                activeColor: Colors.deepPurple,
                onTap: () {
                  setState(() {
                    trothing = true;
                    activeTab = 3;
                    FirebaseFirestore.instance
                        .collection('inbox')
                        .doc(group?.group_name)
                        .delete();
                    Get.offAll(() => ChatPage(
                          group: group!,
                          user: user,
                        ));
                    //screen=ChatPage(group: group!, user: user,);
                    trothing = false;
                  });
                },
              ),
            ),
            BottomBarItem(
              Icons.group,
              "MEMBERS",
              isActive: activeTab == 4,
              activeColor: Colors.deepPurple,
              onTap: () {
                setState(() {
                  trothing = true;
                  activeTab = 4;
                  screen = group_memberScreen(
                      group: group!, user: user, users: users);
                  trothing = false;
                });
              },
            ),
            BottomBarItem(
              Icons.account_circle,
              "ACCOUNT",
              isActive: activeTab == 5,
              activeColor: Colors.deepPurple,
              onTap: () {
                setState(() {
                  trothing = true;
                  activeTab = 5;
                  screen = settingScreen(
                    group: group!,
                    user: user,
                  );
                  trothing = false;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
