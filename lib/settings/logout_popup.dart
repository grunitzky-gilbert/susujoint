import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../theme/font.dart';
import '../theme/palette.dart';
import '../user_authentication/loginScreen.dart';
import '../widget/custom_button.dart';
import '../widget/custom_popup.dart';
import '../widget/custom_snackbar.dart';

/// Render [CustomPopup] when [Logout] button pressed.
class LogoutPopup extends StatefulWidget {
  const LogoutPopup({Key? key}) : super(key: key);

  @override
  State<LogoutPopup> createState() => _LogoutPopupState();
}

class _LogoutPopupState extends State<LogoutPopup> {
  FirebaseAuth auth= FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return CustomPopup(size: 400.0, wids: [

      Text(
        "Are you sure ?",
        style: TextStyle(
            fontFamily: fontFamily,
            fontSize: 19,
            fontWeight: Font.regular,
            color: Palette.font),
        textAlign: TextAlign.center,
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          CustomButton(
            key: const Key('btn-logout-conf'),
            text: "Yes",
            onTap: () async {
               await  auth.signOut().whenComplete(() {
                 Get.offAll(() =>  loginScreen());
               }).onError((error, stackTrace) {
                 customSnackBar("Error", error.toString(), Palette.error);

               });
            },
          ),
          CustomButton(
            key: const Key('btn-logout-decl'),
            text: "No",
            onTap: () => Get.back(),
          )
        ],
      )
    ]);
  }
}
