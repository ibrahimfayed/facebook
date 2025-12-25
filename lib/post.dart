class Post {
  String? userName;
  bool isCreate;
  String? hour;
  String imgPath;
  String? profileImage;
  String postImage;
  String? storyImage; 

  Post({this.userName, this.hour,required this.imgPath,required this.isCreate,this.profileImage,required this.postImage, this.storyImage});
}