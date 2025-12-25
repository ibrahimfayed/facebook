import 'package:flutter/material.dart';
//i seperate it because i will use it a lot of times
class CustumFormTextField extends StatefulWidget {
   CustumFormTextField({super.key, this.HentText,this.onChanged});
   String? HentText;
   Function(String)? onChanged;//i can't use voidcallback here yet because i don't need void fun

  @override
  State<CustumFormTextField> createState() => _CustumFormTextFieldState();
}

class _CustumFormTextFieldState extends State<CustumFormTextField> {
   bool isPasswordVisible = false;
   Icon passwordIcon =  Icon(Icons.visibility_off,color: Color(0xff898F9C),);
   

  @override
  Widget build(BuildContext context) {
    return TextFormField(//step 3 in validation, TextFormField i use instead of TextField because i want to use inside the form 
           style: const TextStyle(color: Colors.black),//here i can change the color of the text entered by the user.
           obscureText: isPasswordVisible ? false : true,//to hide the password and ! because it must take a value
           validator: (value) {//step 4 in validation,value is an empty string '' but not null
             if (value!.isEmpty) {
               return 'field is requied';
             }
             return null;
           },
           onChanged: widget.onChanged,//i use here onChanged not onSubmit because this make the value don't come to me else i make submit
           decoration: InputDecoration(
            hintText: widget.HentText,
            hintStyle: const TextStyle(
              color: Color(0xff898F9C)
            ),
            fillColor: Color(0xffd7dbe5),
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