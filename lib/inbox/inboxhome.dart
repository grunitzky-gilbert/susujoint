import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/color_constants.dart';
import '../model/group_model.dart';
import '../model/inbox_model.dart';
import '../model/user_model.dart';
import '../private/private_chat_screen.dart';
import '../utils/utilities.dart';
import '../widget/loading_view.dart';


class InboxMain extends StatefulWidget {
  final group_model group;
  final user_model user;
  InboxMain({Key? key, required this.group,required this.user});
  @override
  _InboxMainState createState() => _InboxMainState(group: this.group, user: this.user);
}

class _InboxMainState extends State<InboxMain> {
  // Bubble length state management
  final group_model group;
  final user_model user;
  _InboxMainState({Key? key, required this.group,required this.user});
 late String selectId;
  late int selectAction;

  @override
  void initState() {
    super.initState();

  }


  @override
  Widget build(BuildContext context) {
    // print(selectId.toLowerCase() + ' --- ' + selectAction.toString());
    return  Scaffold(
      appBar:  AppBar(
      backgroundColor: Colors.deepPurple,
      title: const Text("Inbox",style:TextStyle(color:Colors.white)),
      centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
    ),
      body:StreamBuilder<QuerySnapshot>(
          stream:FirebaseFirestore.instance.collection('inbox').doc(FirebaseAuth.instance.currentUser?.uid.toString()).collection('my_inbox').where("status",isEqualTo: false ).snapshots(),
          builder: (context,snapshot){
            if(snapshot.hasError){
              return Text(snapshot.error.toString());
            }
            if(!(snapshot.hasData)){
              return LoadingView();
            }
            return ListView.builder(itemCount: snapshot.data?.docs.length,itemBuilder: (context,index){
              return  buildItem(context, snapshot.data?.docs[index],snapshot.data!.docs[index].id.toString());
            });
          }
      ),
    );
  }



  Widget buildItem(BuildContext context, DocumentSnapshot? document,String ide) {
    Size size = MediaQuery.of(context).size;
    if (document != null) {
      inboxModel userChat=inboxModel.fromSnapshot(document);
      if (userChat.id == "${FirebaseAuth.instance.currentUser?.uid}") {
        return SizedBox.shrink();
      } else {
        return Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: TextButton(
              child: Row(
                children: <Widget>[
                  Material(
                    child: userChat.avatar.isNotEmpty
                        ? Image.network(
                      userChat.avatar,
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
                              'New message from ${userChat.name} ',
                              maxLines: 1,
                              style: TextStyle(color: ColorConstants.primaryColor),
                            ),
                            alignment: Alignment.centerLeft,
                            margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                          ),
                          Container(
                            child: Text(
                              ' ${userChat.message}... ${userChat.time}',
                              maxLines: 1,
                              style: TextStyle(color: ColorConstants.primaryColor),
                            ),
                            alignment: Alignment.centerLeft,
                            margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                          )
                        ],
                      ),
                      margin: EdgeInsets.only(left: 20),
                    ),
                  ),
                ],
              ),
              onPressed: () {
                if (Utilities.isKeyboardShowing()) {
                  Utilities.closeKeyboard(context);
                }
                FirebaseFirestore.instance.collection('inbox').doc(FirebaseAuth.instance.currentUser?.uid.toString()).collection('my_inbox').doc(ide).delete();
                Get.to(() =>  PrivateChatPage(peerId: userChat.id, peerAvatar: userChat.avatar, peerNickname: userChat.name));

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
          ),
        );
      }
    } else {
      return SizedBox.shrink();
    }
  }
}
