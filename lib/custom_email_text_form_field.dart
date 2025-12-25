import 'package:flutter/material.dart';

class CustomEmailTextFormField extends StatelessWidget {
   const CustomEmailTextFormField({super.key, this.hentText, this.controller});
  final TextEditingController? controller;
  final String? hentText;
  @override
  Widget build(BuildContext context) {
    return TextFormField(//step 3 in validation, TextFormField i use instead of TextField because i want to use inside the form 
           controller: controller,
           style: const TextStyle(color: Colors.black),//here i can change the color of the text entered by the user.
           validator: (value) {//step 4 in validation,value is an empty string '' but not null
             if (value!.isEmpty) {
               return 'field is requied';
             } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
               return 'Please enter a valid email address';
             }
             return null;
           },
           decoration: InputDecoration(
            hintText: hentText,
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
           ),
           );
  }
}