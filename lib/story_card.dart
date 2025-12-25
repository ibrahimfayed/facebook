import 'package:facebook/data.dart';
import 'package:facebook/first_story.dart';
import 'package:facebook/rest_of_stories.dart';
import 'package:flutter/material.dart';

class StoryCard extends StatelessWidget {
  StoryCard({super.key,required this.index});

  int index;

  @override
  Widget build(BuildContext context) {
    return Data.dataList[index].isCreate 
    ? FirstStory(index: index)
    :
     RestOfStories(index: index);
  }
}


