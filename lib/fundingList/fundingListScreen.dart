import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:susujoints/model/group_model.dart';
import '../constants/color_constants.dart';
import '../widget/avatar_image.dart';
import '../widget/loading_view.dart';
class fundingListScreen extends StatefulWidget {
  final group_model group;
   fundingListScreen({super.key,required this.group});
  @override
  State<fundingListScreen> createState() => _fundingListScreenState(group: this.group);
}

class _fundingListScreenState extends State<fundingListScreen> {
  final group_model group;
   _fundingListScreenState({required this.group});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Beneficiary List",style:TextStyle(color:Colors.white)),backgroundColor: Colors.deepPurple,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
      ),
      body:  StreamBuilder<QuerySnapshot>(
          stream:FirebaseFirestore.instance.collection("payment_list").doc(group.group_name).collection("details").snapshots(),
          builder: (context,snapshot){
            if(snapshot.hasError){
              return Text(snapshot.error.toString());
            }
            if(!(snapshot.hasData)){
              return LoadingView();
            }
            var resources=snapshot.data!.docs;
            return ListView.builder(itemCount:snapshot.data?.docs.length,itemBuilder: (context,index){
              return buildItem(context,snapshot.data?.docs[index]);
            });
          }
      ),

    );
  }



  Widget buildItem(BuildContext context, DocumentSnapshot? document) {

    if (document != null) {
      //group_model userChat=group_model.fromSnapshot(document);
      if (document == "") {
        return SizedBox.shrink();
      } else {

        return Container(
          child: TextButton(
            child: Row(
              children: <Widget>[
                //photo
                AvatarImage(
                  document['photo'],
                  isSVG: false,
                  width: 35,
                  height: 35,
                  radius: 50,
                ),
                const SizedBox(width: 20),

                Flexible(
                  child: Container(
                    child: Column(
                      children: <Widget>[
                        Container(
                          child: Text(
                            '${document['name']}',
                            maxLines: 1,
                            style: TextStyle(color: ColorConstants.primaryColor),
                          ),
                          alignment: Alignment.centerLeft,
                          margin: EdgeInsets.fromLTRB(10, 0, 0, 5),
                        ),


                      ],
                    ),
                    margin: EdgeInsets.only(left: 20),
                  ),
                ),
                //join button
                const SizedBox(width: 20),
                Container(
                  child: Text(
                    'POSITION ${document['position']} ',
                    maxLines: 1,
                    style: TextStyle(color: ColorConstants.primaryColor),
                  ),
                  alignment: Alignment.centerLeft,
                  margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                ),

              ],
            ),
            onPressed: () {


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
