
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;

      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
       apiKey: "AIzaSyDOca4kCPZ0RAaKy2bZegThNKQjlOY732I",
      authDomain: "susujoint-codevista.firebaseapp.com",
      databaseURL:"https://susujoint-codevista.firebaseio.com",
      projectId: "susujoint-codevista",
      storageBucket: "susujoint-codevista.appspot.com",
      messagingSenderId: "371208675328",
      appId: "1:371208675328:web:9cec51e6f2a1a438d0f8e5",
      measurementId: "G-SRNCHDRZNH"
  );

  static const FirebaseOptions android = FirebaseOptions(
      apiKey: "AIzaSyD_8dcGK06JsKkQaaRHq1HmzSA-Y8GWr9w",
      appId: "1:371208675328:android:89ec56e5a31e2852d0f8e5",
      messagingSenderId: "371208675328",
      projectId: "susujoint-codevista",
      databaseURL:"https://susujoint-codevista.firebaseio.com",
      storageBucket: "susujoint-codevista.appspot.com",

  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "AIzaSyDOca4kCPZ0RAaKy2bZegThNKQjlOY732I",
    authDomain: "susujoint-codevista.firebaseapp.com",
    databaseURL:"https://susujoint-codevista.firebaseio.com",
    projectId: "susujoint-codevista",
    storageBucket: "susujoint-codevista.appspot.com",
    messagingSenderId: "371208675328",
    appId: "1:371208675328:ios:89ec56e5a31e2852d0f8e5",
    androidClientId: '406099696497-17qn06u8a0dc717u8ul7s49ampk13lul.apps.googleusercontent.com',
    iosClientId: '406099696497-584r3j0bb2to4prgnjj2nfn1or1pqqbg.apps.googleusercontent.com',
    iosBundleId: 'io.flutter.plugins.firebase.analytics.example',
  );


}
