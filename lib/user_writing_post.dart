import 'package:facebook/messi_circular_avatar.dart';
import 'package:flutter/material.dart';

class UserWritnigPost extends StatelessWidget {
  const UserWritnigPost({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CustomCircularAvatar(
              image: 'assets/images/messi_1.jpg',
              width: 43,
              height: 43,
            ),
          const SizedBox(width: 8,),
           const Text('What’s in Your Mind?',
            style: TextStyle(
             fontSize: 16,
             fontWeight: FontWeight.w500,
             color: Color(0xff898F9C) 
            ),
            ),
          ],
        ),
       const Icon(
          Icons.image,
          color: Colors.green,
          size: 35,)
      ],
    );
  }
}