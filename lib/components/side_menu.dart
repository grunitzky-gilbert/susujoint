import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../doc/FAQPage.dart';
import '../doc/aboutUs.dart';
import '../landing/land.dart';
import '../user_authentication/loginScreen.dart';
import '../user_authentication/registerScreen.dart';
import 'menu_item.dart';

class SideMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      color: Colors.white,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              NavItem(
                title: 'Home',
                tapEvent: () {
                  Get.offAll(()=>LandScreen());
                },
              ),



              SizedBox(height: 10),
              
              NavItem(
                title: 'About Us',
                tapEvent: () {
                  Get.to(()=>AboutUsPage());

                },
              ),
              SizedBox(height: 10),
              NavItem(
                title: 'FAQ',
                tapEvent: () {
                  Get.to(()=>FAQPage());
                },
              ),

              SizedBox(height: 10),
              kIsWeb?SizedBox.shrink():NavItem(
                title: 'Help',
                tapEvent: () async {
                  await launchUrl(Uri.parse('https://wa.me/+233546343566?text=I%20need%20help%20with%20susujoint'));
                },
              ),

              SizedBox(height: 10),
              
              NavItem(
                title: 'Login',
                tapEvent: () {
                  Get.to(()=>loginScreen());

                },
              ),

              SizedBox(height: 10),
              NavItem(
                title: 'Register',
                tapEvent: () {
                  Get.to(()=>RegisterScreen());
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}