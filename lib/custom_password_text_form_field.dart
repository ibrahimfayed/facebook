import 'package:facebook/show_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pw_validator/flutter_pw_validator.dart';
//i seperate it because i will use it a lot of times
class CustomPasswordTextFormField extends StatefulWidget {
   CustomPasswordTextFormField({super.key, this.HentText,this.onChanged,
   //this.flutterPwValidator
   });
   String? HentText;
   Function(String)? onChanged;//i can't use voidcallback here yet because i don't need void fun
   //FlutterPwValidator? flutterPwValidator;
   //TextEditingController? controller;
  @override
  State<CustomPasswordTextFormField> createState() => _CustomPasswordTextFormFieldState();
}

class _CustomPasswordTextFormFieldState extends State<CustomPasswordTextFormField> {
   bool isPasswordVisible = false;
   Icon passwordIcon =  Icon(Icons.visibility_off,color: Color(0xff898F9C),);
   //final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextFormField(//step 3 in validation, TextFormField i use instead of TextField because i want to use inside the form 
      //controller: passwordController,
      style: const TextStyle(color: Colors.black),//here i can change the color of the text entered by the user.
      obscureText: isPasswordVisible ? false : true,//to hide the password and ! because it must take a value
      validator: (value) {//step 4 in validation,value is an empty string '' but not null
        if (value!.isEmpty) {
          return 'field is requied';
        }else if(value.length < 6){
          return 'password length must be at least 6';
        }else if (!RegExp(r'[A-Z]').hasMatch(value)) {
          return 'Password must contain at least one uppercase letter';
        }else if (!RegExp(r'[a-z]').hasMatch(value)) {
          return 'Password must contain at least one lowercase letter';
        }else if (!RegExp(r'[0-9]').hasMatch(value)) {
          return 'Password must contain at least one number';
        }else if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
          return 'Password must contain at least one special character';
        }
        return null;
      },
      onChanged: widget.onChanged,//i use here onChanged not onSubmit because this make the value don't come to me else i make submit
      decoration: InputDecoration(
       hintText: widget.HentText,
       hintStyle: const TextStyle(
         color: Color(0xff898F9C)
       ),
       filled: true,
       fillColor: Color(0xffd7dbe5),
       border: const OutlineInputBorder(
              borderSide: BorderSide(
                color: Color(0xff898F9C)
              ),
            ),
       enabledBorder: const OutlineInputBorder(
         borderSide: BorderSide(
           color: Color(0xff898F9C)
         ),
       ),
       suffixIcon: IconButton(
             onPressed: (){
               setState(() {
                 isPasswordVisible = !isPasswordVisible;
                 if (isPasswordVisible) {
                  passwordIcon =  Icon(Icons.visibility,color: Color(0xff898F9C),); 
                 }else{
                   passwordIcon =  Icon(Icons.visibility_off,color: Color(0xff898F9C),);
                 }
               });
             },
             icon: passwordIcon
           ),
      ),
      ); 
    
  }
}
