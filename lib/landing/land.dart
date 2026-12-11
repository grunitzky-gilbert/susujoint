import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../components/jumbotron.dart';
import '../components/footer.dart';
import '../components/header.dart';
import '../components/side_menu.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../theme/colors.dart';


class LandScreen extends StatefulWidget {
  static const String routeName='/';
  static Route route(){
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_)=>LandScreen(),
    );
  }
  @override
  _LandScreenState createState() => _LandScreenState();
}

class _LandScreenState extends State<LandScreen> {
  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      endDrawer: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 300),
        child: SideMenu(),
      ),
      floatingActionButton:kIsWeb ? null:_buildMidButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniCenterDocked,
      body: SingleChildScrollView(
        child: SafeArea(
            child: Container(
              constraints: BoxConstraints(minHeight: size.height),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[Header(), Jumbotron(), Footer()],
              ),
            ),

        ),
      ),
    );
  }
  Widget _buildMidButton() {
    return Container(
      margin: EdgeInsets.only(top: 35),
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColor.bottomBarColor,
      ),
      child: GestureDetector(
        onTap: () async {
          await launch('https://wa.me/+233546343566?text=I%20need%20help%20with%20susujoint');
          },
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.account_circle,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }
}
