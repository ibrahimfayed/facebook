import 'package:facebook/data.dart';
import 'package:facebook/messi_circular_avatar.dart';
import 'package:flutter/material.dart';

class RestOfStories extends StatelessWidget {
  const RestOfStories({
    super.key,
    required this.index,
  });

  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: 
        EdgeInsets.all(5),
        child: Container(
     width: 112,
     decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(15),
      image: DecorationImage(
        image: AssetImage(Data.dataList[index].storyImage!),
        fit: BoxFit.cover
        ) 
     ),
        child: Stack(
     children: [
       Positioned(
         top: 8,
         left: 8,
         child: CustomCircularAvatar(
           image: Data.dataList[index].imgPath,
           width: 40,
           height: 40,
           )
       )
     ],
        ),
        ),
        );
  }
}
