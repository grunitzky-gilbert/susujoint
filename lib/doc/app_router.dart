import 'package:flutter/material.dart';
import '../deleteAccount/requestAccountScreen.dart';
import '../home/splashScreen.dart';
import '../landing/land.dart';
import '../user_authentication/loginScreen.dart';
import '../user_authentication/registerScreen.dart';
import 'aboutUs.dart';
import '../forgot/forgotScreen.dart';

class AppRouter{
  static Route onGenerateRoute(RouteSettings settings){
    switch(settings.name){
      case '/':
        return LandScreen.route();
      case '/splash':
        return splash.route();
      case '/loginScreen':
        return loginScreen.route();
      case '/RegisterScreen':
        return RegisterScreen.route();
      case '/AboutUsPage':
        return AboutUsPage.route();
      case '/DeleteAccountPage':
        return DeleteAccountPage.route();
      case '/forgotScreen':
        return forgotScreen.route();
      default:
        return LandScreen.route();

    }
  }
  static Route _errorRoute(){
    return LandScreen.route();
  }
}