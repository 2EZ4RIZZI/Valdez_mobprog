import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String avatarAsset;
  final String? imageAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Ricci Valdez',
      date: 'November 30, 2026',
      text: 'Like nga kayo kung pogi ako, haha react naman kung hindi',
      likes: 999,
      comments: 42,
      shares: 5,
      avatarAsset: 'assets/images/profile1.jpg',
    ),
    Post(
      authorName: "Thomaro Malaca",
      date: 'November 20, 2026',
      text: 'kamukha ko talaga si jeo e no',
      likes: 200,
      comments: 18,
      shares: 3,
      avatarAsset: 'assets/images/profile2.jpg',
      imageAsset: 'assets/images/post_image.jpg',
    ),
    Post(
      authorName: 'Ricci Valdez',
      date: 'November 18, 2026',
      text: 'A little progress every day adds up to big results.',
      likes: 86,
      comments: 12,
      shares: 2,
      avatarAsset: 'assets/images/profile1.jpg',
    ),
    Post(
      authorName: 'Thomaro Malaca',
      date: 'November 15, 2026',
      text: 'Weekend food trip with good friends!',
      likes: 143,
      comments: 27,
      shares: 8,
      avatarAsset: 'assets/images/profile2.jpg',
      imageAsset: 'assets/images/post_image.jpg',
    ),
    Post(
      authorName: 'Ricci Valdez',
      date: 'November 12, 2026',
      text: 'Finished another Flutter exercise. Learning by building!',
      likes: 64,
      comments: 9,
      shares: 1,
      avatarAsset: 'assets/images/profile1.jpg',
    ),
    Post(
      authorName: 'Thomaro Malaca',
      date: 'November 9, 2026',
      text: 'What song is everyone listening to today?',
      likes: 51,
      comments: 34,
      shares: 4,
      avatarAsset: 'assets/images/profile2.jpg',
    ),
    Post(
      authorName: 'Ricci Valdez',
      date: 'November 6, 2026',
      text: 'Taking a break and enjoying the view.',
      likes: 112,
      comments: 16,
      shares: 7,
      avatarAsset: 'assets/images/profile1.jpg',
      imageAsset: 'assets/images/post_image.jpg',
    ),
    Post(
      authorName: 'Thomaro Malaca',
      date: 'November 3, 2026',
      text: 'Small steps still move you forward.',
      likes: 73,
      comments: 11,
      shares: 2,
      avatarAsset: 'assets/images/profile2.jpg',
    ),
    Post(
      authorName: 'Ricci Valdez',
      date: 'October 31, 2026',
      text: 'Happy Halloween! Hope everyone has a fun and safe day.',
      likes: 158,
      comments: 21,
      shares: 6,
      avatarAsset: 'assets/images/profile1.jpg',
    ),
    Post(
      authorName: 'Thomaro Malaca',
      date: 'October 28, 2026',
      text: 'Great memories from this week. More to come!',
      likes: 97,
      comments: 14,
      shares: 3,
      avatarAsset: 'assets/images/profile2.jpg',
      imageAsset: 'assets/images/post_image.jpg',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
