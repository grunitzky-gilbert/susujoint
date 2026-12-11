import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constants/color_constants.dart';
import '../model/request_model.dart';
import '../model/user_model.dart';
import '../theme/palette.dart';
import '../widget/custom_button.dart';
import '../widget/custom_snackbar.dart';
import '../widget/loading_view.dart';

class pRequestScreen extends StatefulWidget {
  final user_model user;
  pRequestScreen({required this.user});
  @override
  _pRequestScreentate createState() => _pRequestScreentate(user: this.user);
}

class _pRequestScreentate extends State<pRequestScreen> {
  // Bubble length state management
  final user_model user;
  _pRequestScreentate({required this.user});
  late String selectId;
  late int selectAction;
  bool show_dialog=false;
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
        leading: IconButton( icon: Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title: const Text("Friend Requests",style:TextStyle(color:Colors.white)),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
        //actions: <Widget>[buildPopupMenu()],
      ),
      body:StreamBuilder<QuerySnapshot>(
          stream:FirebaseFirestore.instance.collection('user').doc("Request").collection(FirebaseAuth.instance.currentUser!.email.toString()).snapshots(),
          builder: (context,snapshot){
            if(snapshot.hasError){
              return Text(snapshot.error.toString());
            }
            if(!(snapshot.hasData)){
              return LoadingView();
            }
            return ListView.builder(itemCount: snapshot.data?.docs.length,itemBuilder: (context,index){

              return  buildItem(context, snapshot.data?.docs[index],snapshot.data!.docs[index].id);
            });


          }
      ),
    );
  }



  Widget buildItem(BuildContext context, DocumentSnapshot? document,String id) {
    Size size = MediaQuery.of(context).size;

    if (document != null) {
      request_model userChat=request_model.fromSnapshot(document);
      //UserChat userChat = UserChat.fromDocument(document);
      if (userChat.id == "${FirebaseAuth.instance.currentUser?.uid}") {
        return SizedBox.shrink();
      } else {
        return Padding(
          padding: EdgeInsets.only(left: kIsWeb ? size.width*0.1 : 0,right: kIsWeb ? size.width*0.1 : 0),
          child: Container(
            width:kIsWeb? size.width*0.8:size.width,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                                '${userChat.name}',
                                maxLines: 1,
                                style: TextStyle(color: ColorConstants.primaryColor),
                              ),
                              alignment: Alignment.centerLeft,
                              margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                            ),
                            Container(
                              child: Text(
                                'Date ${userChat.Date}',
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
                SizedBox(width: 10,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomButton(
                      key: const Key('btn-approve-conf'),
                      text: "ACCEPT",
                      onTap: () async {
                        setState(() {
                          show_dialog=true;
                        });
                        show_dialog?_showAlertDialog(context):"";
                        FirebaseFirestore.instance.collection("myFriends").doc(FirebaseAuth.instance.currentUser?.uid.toString()).collection("list").add({
                          "name":userChat.name,
                          "id":userChat.id,
                          "avatar":userChat.avatar
                        });
                        FirebaseFirestore.instance.collection("myFriends").doc(userChat.id).collection("list").add({
                          "name":user.user_name,
                          "id":FirebaseAuth.instance.currentUser?.uid.toString(),
                          "avatar":user.user_photo
                        });

                        setState(() {
                          show_dialog=false;
                        });
                        FirebaseFirestore.instance.collection('user').doc("Request").collection(FirebaseAuth.instance.currentUser!.email.toString()).doc(id).delete();
                        customSnackBar("User Approved successfully","",Palette.success);
                      },
                    ),
                    CustomButton(
                      key: const Key('btn-cancel-decl'),
                      text: "CANCEL",
                      onTap: () {
                        FirebaseFirestore.instance.collection('user').doc("Request").collection(FirebaseAuth.instance.currentUser!.email.toString()).doc(id).delete();
                        customSnackBar("Request Cancel","This request has been cancelled!",Palette.success);
                      },
                    )
                  ],
                )
              ],
            ),

            margin: EdgeInsets.only(bottom: 10, left: 5, right: 5),
          ),
        );
      }
    } else {
      return SizedBox.shrink();
    }
  }
  Future<void> _showAlertDialog(BuildContext context) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog( // <-- SEE HERE
          title: Text('approving..'),
          content: SingleChildScrollView(
            child: LoadingView(),
          ),
        );
      },
    ).then((_) {
      if (!show_dialog) {
        Navigator.of(context).pop();
      }
    });
  }
}