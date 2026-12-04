import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:borinaga_mobprog/widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // Same users, avatars and posts as the newsfeed
  static const List<NotificationWidget> _items = [
    NotificationWidget(
      name: 'Antman',
      description: 'liked your post.',
      post: 'Smol man',
      date: 'Just now',
      numOfLikes: 230,
      avatarImage: 'assets/images/antman.jpg',
      imageUrl: 'assets/images/antman.jpg',
    ),
    NotificationWidget(
      name: 'Clayface',
      description: 'commented on your post.',
      post: 'CLAY MOTO',
      date: '30 minutes ago',
      numOfLikes: 340,
      avatarImage: 'assets/images/clayface.jpg',
      imageUrl: 'assets/images/clayface.jpg',
    ),
    NotificationWidget(
      name: 'ICEMAN',
      description: 'shared your post.',
      post: 'COLDDDD',
      date: '1 hour ago',
      numOfLikes: 275,
      avatarImage: 'assets/images/iceman.jpg',
      imageUrl: 'assets/images/iceman.jpg',
    ),
    NotificationWidget(
      name: 'Red Ranger',
      description: 'liked your post.',
      post: 'RED!',
      date: '3 hours ago',
      numOfLikes: 410,
      avatarImage: 'assets/images/red ranger.jpg',
      imageUrl: 'assets/images/red ranger.jpg',
    ),
    NotificationWidget(
      name: 'Superboy',
      description: 'commented on your post.',
      post: 'Workhard!',
      date: '4 hours ago',
      numOfLikes: 190,
      avatarImage: 'assets/images/superboy.jpg',
      imageUrl: 'assets/images/superboy.jpg',
    ),
    NotificationWidget(
      name: 'Golem',
      description: 'liked your post.',
      post: 'Strength is everything',
      date: '5 hours ago',
      numOfLikes: 560,
      avatarImage: 'assets/images/golem.jpg',
    ),
    NotificationWidget(
      name: 'Iceman',
      description: 'shared your post.',
      post: 'Ice cream season is officially open.',
      date: 'Today',
      numOfLikes: 120,
      avatarImage: 'assets/images/iceman.jpg',
    ),
    NotificationWidget(
      name: 'Red Ranger',
      description: 'commented on your post.',
      post: 'Team training done. Teamwork makes the dream work!',
      date: 'Yesterday',
      numOfLikes: 450,
      avatarImage: 'assets/images/red ranger.jpg',
    ),
    NotificationWidget(
      name: 'Superboy',
      description: 'liked your post.',
      post: "Learning how to cook. Please don't ask about the kitchen.",
      date: 'Yesterday',
      numOfLikes: 205,
      avatarImage: 'assets/images/superboy.jpg',
    ),
    NotificationWidget(
      name: 'Karl',
      description: 'shared your post.',
      post: 'Almost done with the semester. Keep going, everyone!',
      date: '2 days ago',
      numOfLikes: 85,
      avatarImage: 'assets/images/clayface.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: [
          // Notifications created when you like a post in the newsfeed
          ValueListenableBuilder<List<NotificationWidget>>(
            valueListenable: notifications,
            builder: (context, items, _) => Column(
              children: [
                for (final n in items) ...[n, const Divider()],
              ],
            ),
          ),

          for (final n in _items) ...[n, const Divider()],
        ],
      ),
    );
  }
}