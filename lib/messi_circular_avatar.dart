import 'package:flutter/material.dart';

class CustomCircularAvatar extends StatelessWidget {
   CustomCircularAvatar({
    super.key,
    this.width = 0,
    this.height = 0,
    required this.image
  });
double width;
double height;
String image;

  @override
  Widget build(BuildContext context) {
    return Container(
                      width: width,
                      height: height,
                      clipBehavior: Clip.hardEdge,
                      decoration: const BoxDecoration(
    shape: BoxShape.circle,
    //color: Colors.white
                      ),
                      child: Image.asset(
    image,
    fit: BoxFit.cover,
                      ),
                    );
  }
}