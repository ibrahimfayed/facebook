import 'package:facebook/custom_button.dart';
import 'package:facebook/custom_email_text_form_field.dart';
import 'package:facebook/custom_password_text_form_field.dart';
import 'package:facebook/facebook_logo.dart';
import 'package:facebook/home_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});
  static const String routeName = '/login';

  @override
State <LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  GlobalKey <FormState> formkey = GlobalKey();
  TextEditingController emailController = TextEditingController();
  final passwordController = TextEditingController();
  moveToHome(BuildContext context){
    if (formkey.currentState!.validate()) {
      setState(() {
        
      });
      Navigator.pushNamed(context, HomeScreen.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Form(
          key: formkey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                 const SizedBox(height: 50,),
                 const FacebookLogo(),
                 const SizedBox(height: 60,),
                  CustomEmailTextFormField(
                    controller: emailController,
                    hentText: 'Mobile Number or Email Address',
                  ),
                 const SizedBox(height: 24),
                 CustomPasswordTextFormField(
                    HentText: 'Password',
                  ),
                 const SizedBox(height: 40,),
                 CustumBotton(
                  backgroundColor: Color(0xff1877F2),
                  textcolor: Colors.white,
                  onTap: () {
                    moveToHome(context);
                  },
                  text: 'Login',
                 ),
                 const SizedBox(height: 24),
                const Text('Forgotten Password ?',
                 textAlign: TextAlign.center,
                 style: TextStyle(
                  color: Color(0xff898F9C)
                 ),
                 ),
                 const SizedBox(height: 224,),
                 CustumBotton(
                   text: 'Create Account',
                   backgroundColor: Colors.white,
                   textcolor: Color(0xff1877F2),
                   ),
                   const SizedBox(height: 10,),
                   Align(
                    alignment: Alignment.bottomCenter,
                    child: SizedBox(
                      height: 60,
                      width: 100,
                      child: Image.asset('assets/images/meta_logo.png')),
                  ),
              
              
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

