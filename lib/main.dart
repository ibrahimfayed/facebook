import 'dart:async';

import 'package:facebook/home_screen.dart';
import 'package:facebook/login_screen.dart';
import 'package:facebook/splash_screen.dart';
import 'package:flutter/material.dart';
//import 'package:flutter_native_splash/flutter_native_splash.dart';

void main() {
  //WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  //FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  runApp( FacebookApp());
  //print('start');
  //Timer(Duration(seconds: 5), (){
    //print('end');
    //FlutterNativeSplash.remove();
  //});

}

class FacebookApp extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        LoginScreen.routeName:(_)=>LoginScreen(),
        SplashScreen.routeName:(_)=>SplashScreen(),
        HomeScreen.routeName:(_)=>HomeScreen()
  },
      initialRoute: SplashScreen.routeName,
    );
  }
}
