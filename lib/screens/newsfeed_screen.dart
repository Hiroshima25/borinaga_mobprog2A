import 'package:flutter/material.dart';
import 'package:borinaga_mobprog/widgets/newsfeed_card.dart';
 
class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        // POSTS WITH IMAGES
 
        NewsfeedCard(
          userName: "Antman",
          postContent: "Smol man",
          date: "Just now",
          numOfLikes: 230,
          profileImage: 'assets/images/antman.jpg',
          hasImage: true,
          postImage: 'assets/images/antman.jpg',
        ),
 
        NewsfeedCard(
          userName: "Clayface",
          postContent: "CLAY MOTO",
          date: "30 minutes ago",
          numOfLikes: 340,
          profileImage: 'assets/images/clayface.jpg',
          hasImage: true,
          postImage: 'assets/images/clayface.jpg',
        ),
 
        NewsfeedCard(
          userName: "ICEMAN",
          postContent: "COLDDDD",
          date: "1 hour ago",
          numOfLikes: 275,
          profileImage: 'assets/images/iceman.jpg',
          hasImage: true,
          postImage: 'assets/images/iceman.jpg',
        ),
 
        NewsfeedCard(
          userName: "Red Ranger",
          postContent: "RED!",
          date: "3 hours ago",
          numOfLikes: 410,
          profileImage: 'assets/images/red ranger.jpg',
          hasImage: true,
          postImage: 'assets/images/red ranger.jpg',
        ),
 
        NewsfeedCard(
          userName: "Superboy",
          postContent: "Workhard!",
          date: "4 hours ago",
          numOfLikes: 190,
          profileImage: 'assets/images/superboy.jpg',
          hasImage: true,
          postImage: 'assets/images/superboy.jpg',
        ),
 
        // TEXT-ONLY POSTS
 
        NewsfeedCard(
          userName: "Golem",
          postContent: "Strength is everything",
          date: "5 hours ago",
          numOfLikes: 560,
          profileImage: 'assets/images/golem.jpg',
        ),
 
        NewsfeedCard(
          userName: "Iceman",
          postContent: "Ice cream season is officially open.",
          date: "Today",
          numOfLikes: 120,
          profileImage: 'assets/images/iceman.jpg',
        ),
 
        NewsfeedCard(
          userName: "Red Ranger",
          postContent: "Team training done. Teamwork makes the dream work!",
          date: "Yesterday",
          numOfLikes: 450,
          profileImage: 'assets/images/red ranger.jpg',
        ),
 
        NewsfeedCard(
          userName: "Superboy",
          postContent: "Learning how to cook. Please don't ask about the kitchen.",
          date: "Yesterday",
          numOfLikes: 205,
          profileImage: 'assets/images/superboy.jpg',
        ),
 
        NewsfeedCard(
          userName: "Karl",
          postContent: "Almost done with the semester. Keep going, everyone!",
          date: "2 days ago",
          numOfLikes: 85,
          profileImage: 'assets/images/clayface.jpg',
        ),
      ],
    );
  }
}