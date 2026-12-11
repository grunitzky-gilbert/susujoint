import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../doc/FAQPage.dart';
import '../doc/aboutUs.dart';
import '../landing/land.dart';
import '../responsive.dart';
import '../theme/colors.dart';
import '../user_authentication/loginScreen.dart';
import '../user_authentication/registerScreen.dart';
import 'menu_item.dart';

class Header extends StatelessWidget {
  const Header({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.deepPurple,

      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Row(
        children: <Widget>[
          Image.asset(
            'assets/images/main_1.png',
            width: 50,
          ),
          SizedBox(width: 10),
          Text(
            "SUSUJOINTS",
              style: TextStyle(color:Colors.white)
            //style: GoogleFonts.indieFlower(fontSize: 18),
          ),
          Spacer(),
          if (!isMobile(context))
            Row(
              children: [
                NavItem(
                  title: 'Home',
                  tapEvent: () {
                    Get.offAll(()=>LandScreen());

                  },
                ),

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

                NavItem(
                  title: 'Login',
                  tapEvent: () {
                    Get.to(()=>loginScreen());

                  },
                ),
                NavItem(
                  title: 'Register',
                  tapEvent: () {
                    Get.to(()=>RegisterScreen());
                  },
                ),
              ],
            ),
          if (isMobile(context))
            IconButton(
                icon: Icon(Icons.menu,color:Colors.white),
                onPressed: () {
                  Scaffold.of(context).openEndDrawer();
                })
        ],
      ),
    );
  }
}
