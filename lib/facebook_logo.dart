
import 'package:flutter/material.dart';

class FacebookLogo extends StatelessWidget {
  const FacebookLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: SizedBox(
        height: 100,
        width: 100,
        child: Image.asset('assets/images/app_rounded_logo.png')),
    );
  }
}