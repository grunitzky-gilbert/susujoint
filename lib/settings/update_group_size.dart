import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/group_model.dart';
import '../theme/palette.dart';
import '../widget/custom_snackbar.dart';
import '../widget/custom_text_input.dart';

class updateGroupSizeScreen extends StatefulWidget {
  final group_model group;
  const updateGroupSizeScreen({super.key, required this.group});
  @override
  State<updateGroupSizeScreen> createState() => _updateGroupSizeScreenState(group: this.group);
}

class _updateGroupSizeScreenState extends State<updateGroupSizeScreen> {
  final group_model group;
   _updateGroupSizeScreenState({ required this.group});

  final codeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        leading: IconButton( icon: const Icon(Icons.arrow_back,color:Colors.white),onPressed: (){
          Get.back();
        }),
        title:const Center(child:  Text("Update Group Size",style:TextStyle(color:Colors.black))),
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom:Radius.circular(30)),
        ),
        //actions: <Widget>[buildPopupMenu()],
      ),
      body: SingleChildScrollView(
        child:Column(
          children: [
            CustomTextInput(
              key: const Key('input-code'),
              text: "Enter group size",
              controller: codeController,
            ),
            ElevatedButton(
              style:ElevatedButton.styleFrom(backgroundColor:Colors.deepPurple),
              onPressed: () {
                if(codeController.text !=null  && codeController.text.numericOnly==true && group.g_size>int.parse(codeController.text)){

                  FirebaseFirestore.instance.collection("group").doc(group.group_name).update({
                    "group_members_uid":int.parse(codeController.text),
                  }).whenComplete(() {
                    customSnackBar("Group size","Update successful",Palette.success);
                    Get.back();
                  });
                }else{
                  customSnackBar("Group Size","Update error. Group size number must be numbers only and must be  greater than ${group.g_size}",Palette.success);
                }

              },
              child:const Text('SAVE'),
            )

          ],
        ),
      ),
    );
  }
}
