import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flutter/material.dart';

import '../landing/land.dart';

class splash extends StatelessWidget {

  static const String routeName='/splash';
  static Route route(){
    return MaterialPageRoute(
      settings: RouteSettings(name: routeName),
      builder: (_)=>splash(),
    );
  }
   splash({super.key});
  @override
  Widget build(BuildContext context) {
    print("this is splash");
    return FlutterSplashScreen.scale(
      gradient:const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors:[Colors.deepPurple,Colors.purple]
      ),
      childWidget:SizedBox(
          height: 100,
          child:Image.asset('assets/images/logo.png')
      ),
      duration:const Duration(milliseconds: 1500),
      animationDuration:const Duration(milliseconds: 1000),
      onAnimationEnd:(){},
      nextScreen: LandScreen(),
      // useImmersiveMode:true,
    );
  }
}