import 'package:facebook/data.dart';
import 'package:facebook/post_items.dart';
import 'package:flutter/material.dart';

class PostItemsListView extends StatelessWidget {
  const PostItemsListView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 16),
      height: 271,
      child: ListView.builder(
          // shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: Data.dataList.length,
          itemBuilder: (context, index) => post(index: index),),
    );
  }
}