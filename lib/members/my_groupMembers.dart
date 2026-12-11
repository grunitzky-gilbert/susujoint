import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:susujoints/model/model.dart';
import '../constants/color_constants.dart';
import '../private/private_chat_screen.dart';

class group_memberScreen extends StatefulWidget {
  final group_model group;
  final user_model user;
  final List<user_model> users;
   group_memberScreen({super.key, required this.group,required this.user,required this.users});
  @override
  State<group_memberScreen> createState() => _group_memberScreenState(group: this.group, user: this.user,users:this.users);
}

class _group_memberScreenState extends State<group_memberScreen> {
  final group_model group;
  final user_model user;
  final List<user_model> users;

  _group_memberScreenState({ required this.group,required this.user,required this.users});

  @override
  void initState() {
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,

        appBar: AppBar(title: const Center(child: Text("Group Members",style:TextStyle(color:Colors.white)), ),
          backgroundColor: Colors.deepPurple,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
          ),
        ),
        body: users.isEmpty? Center(child:Text("No member found!") ,): ListView.builder(
            padding: EdgeInsets.all(10),
            itemBuilder: (context, index) => buildItem(context, users[index], index ),
            itemCount: users.length,
            ),
    );
  }
  Widget buildItem(BuildContext context, user_model user,int index) {
    Size size = MediaQuery.of(context).size;
    return Padding(
      padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1: 0,right: kIsWeb ? size.width*0.1 : 0),
      child: Container(
          width:kIsWeb? size.width*0.8:size.width,
          child: TextButton(
              onPressed: () {
                //call member when tapped
                Get.to(()=>PrivateChatPage(peerId: group.group_members_uid[index], peerAvatar: user.user_photo, peerNickname: user.user_name,));
              },
              child: Row(
                  children: <Widget>[
                    Material(
                      child: user.user_photo.isNotEmpty
                          ? Image.network(
                        user.user_photo,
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
                                '${user.user_name}',
                                maxLines: 1,
                                style: TextStyle(color: ColorConstants.primaryColor),
                              ),
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                            ),
                            Container(
                              child: Text(
                                '${user.user_phone}',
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

                  ]
              )
          )
      ),
    );
  }
}
