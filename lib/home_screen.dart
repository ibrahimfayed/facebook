import 'package:facebook/custom_divider.dart';
import 'package:facebook/data.dart';
import 'package:facebook/messi_circular_avatar.dart';
import 'package:facebook/post_items.dart';
import 'package:facebook/post_items_list_view.dart';
import 'package:facebook/story_card.dart';
import 'package:facebook/user_writing_post.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});
  static const String routeName = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _currentIndex = _tabController.index;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leadingWidth: 156,
        leading: Padding(
          padding: EdgeInsets.only(left: 11.0),
          child: Image.asset(
            'assets/images/Facebook.png',
            fit: BoxFit.contain,
          ),
        ),
        actions: [
          Image.asset('assets/images/Plus.png'),
          const SizedBox(
            width: 12,
          ),
          const Icon(
            Icons.search,
            size: 30,
          ),
          const SizedBox(
            width: 12,
          ),
          Image.asset(
            'assets/images/Messenger.png',
          ),
          const Padding(padding: EdgeInsetsDirectional.only(start: 20)),
        ],
        bottom: TabBar(
            controller: _tabController,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(
                icon: Icon(
                  Icons.home,
                  color: _currentIndex == 0 ? Colors.blue : Color(0xff898F9C),
                  size: 35,
                ),
              ),
              Tab(
                child: Image.asset(
                  'assets/images/watch.png',
                  color: _currentIndex == 1 ? Colors.blue : Color(0xff898F9C),
                  colorBlendMode: BlendMode.srcIn,
                ),
              ),
              Tab(
                child: Image.asset(
                  'assets/images/Store.png',
                  color: _currentIndex == 2 ? Colors.blue : Color(0xff898F9C),
                  colorBlendMode: BlendMode.srcIn,
                ),
              ),
              Tab(
                child: Image.asset(
                  'assets/images/Profile.png',
                  color: _currentIndex == 3 ? Colors.blue : Color(0xff898F9C),
                  colorBlendMode: BlendMode.srcIn,
                ),
              ),
              Tab(
                child: Image.asset(
                  'assets/images/Notification.png',
                  color: _currentIndex == 4 ? Colors.blue : Color(0xff898F9C),
                  colorBlendMode: BlendMode.srcIn,
                ),
              ),
              Tab(
                child: CustomCircularAvatar(
                  image: 'assets/images/messi_1.jpg',
                  height: 31,
                  width: 31,
                ),
              )
            ]),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 18, right: 15, left: 11),
                child: UserWritnigPost(),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 11),
                child: CustomDivider(),
              ),
              Container(
                padding: EdgeInsets.only(left: 11),
                height: 178,
                child: ListView.builder(
                    itemCount: Data.dataList.length,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => StoryCard(index: index)),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: CustomDivider(),
              ),
                      
            ],
          ),
        ),
        SliverFillRemaining(
          child: PostItemsListView(),
        )
        ],
        
      ),
    );
  }
}



