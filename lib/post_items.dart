import 'package:facebook/custom_divider.dart';
import 'package:facebook/data.dart';
import 'package:facebook/messi_circular_avatar.dart';
import 'package:flutter/material.dart';

class post extends StatelessWidget {
  post({super.key, required this.index});
  int index;
  @override
  Widget build(BuildContext context) {
    return Data.dataList[index].isCreate
        ? Container()
        : Container(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    CustomCircularAvatar(
                      image: Data.dataList[index].profileImage!,
                      height: 53,
                      width: 53,
                    ),
                    const SizedBox(width: 12,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Data.dataList[index].userName!,
                        style:const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff242527)
                        ),
                        ),
                       const SizedBox(height: 4,),
                       Row(
                         children: [
                           Text(
                              Data.dataList[index].hour!,
                            style:const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff898F9C)
                              
                            ),
                            ),
                            const SizedBox(width: 4,),
                            const Icon(Icons.language,color: Color(0xff898F9C),)
                         ],
                       ),
            
            
                      ],
                    ),
                    const Spacer(),
                    const Icon(
                      Icons.more_horiz,
                    color: Colors.black,
                    size: 30,)
                  ],
                ),
                Container(
                  child: Image.asset(
                    Data.dataList[index].postImage,
                    fit: BoxFit.fill,),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Row(
                          children: [
                            Image.asset('assets/images/heart-2.png'),
                            const SizedBox(width: 8,),
                            Image.asset('assets/images/comment.png'),
                            const SizedBox(width: 8,),
                            Image.asset('assets/images/share.png')
                        
                          ],
                        ),
                      ],
                    ),
                    Image.asset('assets/images/save.png')
                  ],
                ),
                const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: CustomDivider(),
              ),
              ],
            ),
          );
  }
}
