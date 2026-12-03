import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';
 
// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.
 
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
      authorName: 'Franz Sandoval',
      date: 'November 18, 2026',
      text: 'LF Bilyaran',
      likes: 86,
      comments: 12,
      shares: 2,
      avatarAsset: 'assets/images/profile3.jpg',
    ),
    Post(
      authorName: 'Lance Quinones',
      date: 'November 15, 2026',
      text: 'belated happy halloween sa lahat! sana nag enjoy kayo sa trick or treat',
      likes: 143,
      comments: 27,
      shares: 8,
      avatarAsset: 'assets/images/profile4.jpg',
      imageAsset: 'assets/images/post_image1.jpg',
    ),
    Post(
      authorName: 'Ricci Valdez',
      date: 'November 12, 2026',
      text: 'What song is everyone listening to today?',
      likes: 64,
      comments: 9,
      shares: 1,
      avatarAsset: 'assets/images/profile1.jpg',
      imageAsset: 'assets/images/post_image2.jpg',
    ),
    Post(
      authorName: 'Kristan Rivera',
      date: 'November 9, 2026',
      text: 'LF tatakuin',
      likes: 51,
      comments: 34,
      shares: 4,
      avatarAsset: 'assets/images/profile5.jpg',
    ),
    Post(
      authorName: 'Dave Calleja',
      date: 'November 6, 2026',
      text: 'Ensayo lang!!  ',
      likes: 112,
      comments: 16,
      shares: 7,
      avatarAsset: 'assets/images/profile6.jpg',
      imageAsset: 'assets/images/post_image3.jpg',
    ),
    Post(
      authorName: 'Dio Despogado',
      date: 'November 3, 2026',
      text: 'fs mouse',
      likes: 73,
      comments: 11,
      shares: 2,
      avatarAsset: 'assets/images/profile7.jpg',
      imageAsset: 'assets/images/post_image4.jpg',
    ),
    Post(
      authorName: 'Arjay Postor',
      date: 'October 31, 2026',
      text: 'dos dos lang',
      likes: 158,
      comments: 21,
      shares: 6,
      avatarAsset: 'assets/images/profile8.jpg',
      imageAsset: 'assets/images/post_image5.jpg',
    ),
    Post(
      authorName: 'Hanz Dela Cruz',
      date: 'October 28, 2026',
      text: 'DBTK: Dindong Bili Tayo Kape',
      likes: 97,
      comments: 14,
      shares: 3,
      avatarAsset: 'assets/images/profile9.jpg',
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
 