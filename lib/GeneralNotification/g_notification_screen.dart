import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../constants/color_constants.dart';
import '../model/general_notification_model.dart';
import '../model/user_model.dart';
import '../private/private_request.dart';
import '../services/Gnotification_provider.dart';
import '../widget/loading_view.dart';
class generalNScreen extends StatefulWidget {
  final user_model user;
  generalNScreen({required this.user});

  @override
  State<generalNScreen> createState() => _generalNScreenState(user: this.user);
}

class _generalNScreenState extends State<generalNScreen> {
  final user_model user;
  _generalNScreenState({required this.user});
  final ScrollController listScrollController = ScrollController();
  int _limit = 20;
  int _limitIncrement = 20;
  late GnotificationProvider NProvider;
  @override
  void initState() {
    super.initState();
    listScrollController.addListener(scrollListener);
    NProvider = context.read<GnotificationProvider>();

  }

  void scrollListener() {
    if (listScrollController.offset >= listScrollController.position.maxScrollExtent &&
        !listScrollController.position.outOfRange) {
      setState(() {
        _limit += _limitIncrement;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications"),backgroundColor:Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body:  Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
                stream: NProvider.getNotificationStreamFireStore(FirebaseAuth.instance.currentUser!.email.toString(), _limit, ""),
                builder: (context,snapshot){
                  if(snapshot.hasError){
                    return Text(snapshot.error.toString());
                  }
                  if(!(snapshot.hasData)){
                    return LoadingView();
                  }
                  return ListView.builder(
                      padding: EdgeInsets.all(10),
                      itemBuilder: (context,index){
                        return buildItem(context,snapshot.data?.docs[index],snapshot.data!.docs[index].id);
                        },
                      itemCount:snapshot.data?.docs.length,
                      controller: listScrollController,
                  );
                }
            ),
          ),
        ],
      ),

    );
  }



  Widget buildItem(BuildContext context, DocumentSnapshot? document2,String id) {

    if (document2 != null) {
      gNotificationModel document=gNotificationModel.fromSnapshot(document2);
      if (document2 == "") {
        return SizedBox.shrink();
      } else {
        return Container(
          child: TextButton(
            child: Row(
              children: <Widget>[

                Flexible(
                  child: Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                          child: Text(
                            '${document.message}',
                            maxLines: 1,
                            style: TextStyle(color: ColorConstants.primaryColor),
                          ),
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                        ),
                        Container(
                          child: Text(
                            '${document.time} ',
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
                //join button



              ],
            ),
            onPressed: () {
              if(document.Screen=="friend_request"){
                //friend request screen
                FirebaseFirestore.instance.collection('General').doc("Notification").collection(FirebaseAuth.instance.currentUser!.email.toString()).doc(id).delete();
                Get.to(()=>pRequestScreen(user: this.user,));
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
