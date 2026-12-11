import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../constants/color_constants.dart';
import '../model/user_model.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../private/private_chat_screen.dart';
import '../utils/utilities.dart';
import '../widget/loading_view.dart';

class myFreindsList extends StatefulWidget {
  final user_model user;
   myFreindsList({super.key, required this.user});
  @override
  State<myFreindsList> createState() => _myFreindsListState(user:this.user);
}

class _myFreindsListState extends State<myFreindsList> {
  final user_model user;
   _myFreindsListState({ required this.user});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(title: const Text("Friends"),backgroundColor: Colors.deepPurple,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
          ),
        ),
        body: StreamBuilder<QuerySnapshot>(
            stream:FirebaseFirestore.instance.collection("myFriends").doc(FirebaseAuth.instance.currentUser?.uid.toString()).collection("list").snapshots(),
            builder: (context,snapshot){
              if(snapshot.hasError){
                return Text(snapshot.error.toString());
              }
              if(!(snapshot.hasData)){
                return LoadingView();
              }
              return ListView.builder(itemCount:snapshot.data?.docs.length,itemBuilder: (context,index){
                return buildItem(context,snapshot.data?.docs[index]);
              });
            }
        ),
    );
  }

  Widget buildItem(BuildContext context, DocumentSnapshot? document) {
    Size size = MediaQuery.of(context).size;
    if (document != null) {
      if (document['id'] == "${FirebaseAuth.instance.currentUser?.uid}") {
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
                    child: document['avatar'].isNotEmpty
                        ? Image.network(
                      document['avatar'],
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
                              document['name'],
                              maxLines: 1,
                              style: TextStyle(color: Colors.black),
                            ),
                            alignment: Alignment.centerLeft,
                            margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                          ),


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
                Get.to(()=>PrivateChatPage(peerId: document['id'], peerAvatar: document['avatar'], peerNickname: document['name'],));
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
