import 'package:flutter/material.dart';
import '../widgets/notification.dart' as notification_widget;

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
  });

  final String name;
  final String post;
  final String description;
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<NotificationData> _notifications = [
    NotificationData(
      name: 'Thomaro Malaca',
      post: 'Photo',
      description: 'liked your post.',
    ),
    NotificationData(
      name: 'Mika Santos',
      post: 'Status',
      description: 'commented: Looking great!',
    ),
    NotificationData(
      name: 'Jules Reyes',
      post: 'Photo',
      description: 'reacted to your photo.',
    ),
    NotificationData(
      name: 'Thomaro Malaca',
      post: 'Status',
      description: 'commented: Haha, true!',
    ),
    NotificationData(
      name: 'Aira Cruz',
      post: 'Story',
      description: 'mentioned you in a story.',
    ),
    NotificationData(
      name: 'Noah Garcia',
      post: 'Photo',
      description: 'liked your post.',
    ),
    NotificationData(
      name: 'Mika Santos',
      post: 'Status',
      description: 'shared your post.',
    ),
    NotificationData(
      name: 'Jules Reyes',
      post: 'Photo',
      description: 'commented: Where was this taken?',
    ),
    NotificationData(
      name: 'Aira Cruz',
      post: 'Status',
      description: 'reacted to your update.',
    ),
    NotificationData(
      name: 'Noah Garcia',
      post: 'Photo',
      description: 'commented: Nice shot!',
    ),
    NotificationData(
      name: 'Thomaro Malaca',
      post: 'Status',
      description: 'mentioned you in a comment.',
    ),
    NotificationData(
      name: 'Mika Santos',
      post: 'Photo',
      description: 'liked your photo.',
    ),
    NotificationData(
      name: 'Jules Reyes',
      post: 'Story',
      description: 'replied to your story.',
    ),
    NotificationData(
      name: 'Aira Cruz',
      post: 'Status',
      description: 'commented: See you there!',
    ),
    NotificationData(
      name: 'Noah Garcia',
      post: 'Photo',
      description: 'shared your photo.',
    ),
    NotificationData(
      name: 'Thomaro Malaca',
      post: 'Photo',
      description: 'reacted to your post.',
    ),
    NotificationData(
      name: 'Mika Santos',
      post: 'Status',
      description: 'commented: Congratulations!',
    ),
    NotificationData(
      name: 'Jules Reyes',
      post: 'Photo',
      description: 'liked your post.',
    ),
    NotificationData(
      name: 'Aira Cruz',
      post: 'Status',
      description: 'shared your update.',
    ),
    NotificationData(
      name: 'Noah Garcia',
      post: 'Story',
      description: 'mentioned you in a story.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = _notifications[index];
        return notification_widget.Notification(
          name: item.name,
          post: item.post,
          description: item.description,
        );
      },
    );
  }
}
