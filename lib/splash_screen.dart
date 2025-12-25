import 'dart:async';

import 'package:facebook/facebook_logo.dart';
import 'package:facebook/login_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
static const String routeName = '/splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), (){
      Navigator.of(context).pushNamed(LoginScreen.routeName);

    });
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3,),
              const FacebookLogo(),
              const Spacer(flex: 3,),
              //SizedBox(height: 70,),
              Align(
                alignment: Alignment.bottomCenter,
                child: SizedBox(
                  height: 60,
                  width: 100,
                  child: Image.asset('assets/images/meta_logo.png')),
              ),
             const Spacer(flex: 1,)
              
            ],
          ),
      ),
    );
  }
}
