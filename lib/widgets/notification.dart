import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:borinaga_mobprog/widgets/custom_text.dart';
import 'package:borinaga_mobprog/constants.dart';
import 'package:borinaga_mobprog/screens/detail_screen.dart';
 
// Listahan ng notifications (shared ng newsfeed at notification screen)
final ValueNotifier<List<NotificationWidget>> notifications = ValueNotifier(
  [],
);
 
class NotificationWidget extends StatelessWidget {
  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage,
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });
 
  final String name;
  final String post;
  final String description;
  final String? avatarImage;
  final String date;
  final int numOfLikes;
  final String imageUrl;
 
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: post,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: avatarImage ?? '',
              ),
            ),
          );
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(25),
              backgroundImage: avatarImage != null
                  ? (avatarImage!.startsWith('assets/')
                      ? AssetImage(avatarImage!)
                      : NetworkImage(avatarImage!))
                  : null,
              child: avatarImage == null ? const Icon(Icons.person) : null,
            ),
            SizedBox(width: ScreenUtil().setSp(10)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ), // CustomText
                CustomText(
                  text: 'Post: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ), // CustomText
                CustomText(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ), // CustomText
              ],
            ), // Column
            const Spacer(),
            const Icon(Icons.more_horiz),
          ],
        ), // Row
      ),
    ); // Container
  }
}