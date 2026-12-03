import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/notification.dart' as notif;
 
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});
 
  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}
 
class _NotificationScreenState extends State<NotificationScreen> {
  static const Map<String, String> _profileAssetsByName = {
    'Ricci Valdez': 'assets/images/profile1.jpg',
    'Thomaro Malaca': 'assets/images/profile2.jpg',
    'Franz Sandoval': 'assets/images/profile3.jpg',
    'Lance Quinones': 'assets/images/profile4.jpg',
    'Kristan Rivera': 'assets/images/profile5.jpg',
    'Dave Calleja': 'assets/images/profile6.jpg',
    'Dio Despogado': 'assets/images/profile7.jpg',
    'Arjay Postor': 'assets/images/profile8.jpg',
    'Hanz Dela Cruz': 'assets/images/profile9.jpg',
  };
 
  final List<Map<String, String>> notifications = [
    {
      'name': 'Thomaro Malaca',
      'post': 'New Photo',
      'description': 'Liked your recent post.',
    },
    {
      'name': 'Ricci Valdez',
      'post': 'New Story',
      'description': 'Replied to your story.',
    },
    {
      'name': 'Franz Sandoval',
      'post': 'New Post',
      'description': 'Commented on your post.',
    },
    {
      'name': 'Lance Quinones',
      'post': 'New Photo',
      'description': 'Reacted to your picture.',
    },
    {
      'name': 'Kristan Rivera',
      'post': 'New Post',
      'description': 'Started following you.',
    },
    {
      'name': 'Kristan Rivera',
      'post': 'New Video',
      'description': 'Shared your video.',
    },
    {
      'name': 'Dave Calleja',
      'post': 'New Comment',
      'description': 'Mentioned you in a comment.',
    },
    {
      'name': 'Lance Quinones',
      'post': 'New Story',
      'description': 'Reacted to your story.',
    },
    {
      'name': 'Dio Despogado',
      'post': 'New Photo',
      'description': 'Liked your latest picture.',
    },
    {
      'name': 'Arjay Postor',
      'post': 'New Post',
      'description': 'Shared your post.',
    },
    {
      'name': 'Hanz Dela Cruz',
      'post': 'New Video',
      'description': 'Commented on your video.',
    },
    {
      'name': 'Thomaro Malaca',
      'post': 'New Photo',
      'description': 'Tagged you in a photo.',
    },
    {
      'name': 'Ricci Valdez',
      'post': 'New Post',
      'description': 'Posted a new update.',
    },
    {
      'name': 'Dave Calleja',
      'post': 'New Story',
      'description': 'Mentioned you in his story.',
    },
    {
      'name': 'Thomaro Malaca',
      'post': 'New Comment',
      'description': 'Replied to your comment.',
    },
    {
      'name': 'Arjay Postor',
      'post': 'New Photo',
      'description': 'Liked your profile picture.',
    },
    {
      'name': 'Franz Sandoval',
      'post': 'New Video',
      'description': 'Shared a video with you.',
    },
    {
      'name': 'Hanz Dela Cruz',
      'post': 'New Post',
      'description': 'Started following you.',
    },
    {
      'name': 'Lance Quinones',
      'post': 'New Story',
      'description': 'Viewed your story.',
    },
    {
      'name': 'Dio Despogado',
      'post': 'New Photo',
      'description': 'Commented on your latest picture.',
    },
  ];
 
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          final name = item['name']!;
 
          return notif.Notification(
            name: name,
            post: item['post']!,
            description: item['description']!,
            avatarAsset:
                _profileAssetsByName[name] ?? 'assets/images/profile1.jpg',
          );
        },
      ),
    );
  }
}