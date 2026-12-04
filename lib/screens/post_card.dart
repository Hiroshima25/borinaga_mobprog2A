import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:borinaga_mobprog/constants.dart';
import 'package:borinaga_mobprog/screens/detail_screen.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.avatarImage,
    this.imageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? avatarImage;
  final String imageUrl;

  // Local assets and web images both work
  ImageProvider _provider(String path) => path.startsWith('assets/')
      ? AssetImage(path) as ImageProvider
      : NetworkImage(path);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.only(bottom: 12.h),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.r),
        // Enhancement 1: tapping the post opens it in DetailScreen
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl,
                profileImageUrl: avatarImage ?? '',
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 23.r,
                    backgroundColor: fbDarkPrimary,
                    backgroundImage:
                        avatarImage != null ? _provider(avatarImage!) : null,
                    child: avatarImage == null
                        ? const Icon(Icons.person, color: Colors.white)
                        : null,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          userName,
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            color: fbPrimary,
                          ),
                        ),
                        Text(
                          date,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz, color: fbPrimary),
                ],
              ),
              SizedBox(height: 12.h),
              Text(
                postContent,
                style: TextStyle(fontSize: 14.sp, color: Colors.black87),
              ),
              if (imageUrl.isNotEmpty) ...[
                SizedBox(height: 12.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Image(
                    image: _provider(imageUrl),
                    width: double.infinity,
                    height: 210.h,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 210.h,
                      color: const Color(0xFFE9BCB9),
                      child: const Center(
                        child: Icon(Icons.image_not_supported, size: 40),
                      ),
                    ),
                  ),
                ),
              ],
              SizedBox(height: 12.h),
              Row(
                children: [
                  Icon(Icons.favorite, color: fbLightPrimary, size: 18.sp),
                  SizedBox(width: 5.w),
                  Text(
                    '$numOfLikes likes',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}