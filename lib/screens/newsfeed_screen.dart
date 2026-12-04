import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// Post 1 is MY post (no image). Post 2 is by a CLASSMATE (with image).

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.comments = 0,
    this.shares = 0,
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
  bool liked = false;
  final String? avatarAsset; // profile image (Enhancement 2)
  final String? imageAsset; // null = post has no image (Enhancement 1)
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Alex Sen', // TODO: replace with your own name
      date: 'October 11',
      text: 'INC po ako wag nyo ako babatiin mxas', // TODO: or write your own post text
      likes: 100,
      avatarAsset: 'assets/images/ethan.jpg', // TODO: your own photo
      imageAsset: null,
      comments: 56,
      shares: 11,
    ),
    Post(
      authorName: "Nessy Mae", // TODO: replace with classmate's name
      date: 'December 2',
      text: 'Merry Christmas pOoOo~',
      likes: 200,
      avatarAsset: 'assets/images/miffy.jpg',
      imageAsset: 'assets/images/nessy.jpg',
      comments: 45,
      shares: 4,
    ),
    Post(
      authorName: 'Ethan',
      date: 'December 3',
      text: 'Finished my project!',
      likes: 85,
      comments: 12,
      shares: 2,
      avatarAsset: 'assets/images/ethan.jpg',
      imageAsset: null,
    ),
    Post(
      authorName: 'Miffy',
      date: 'December 3',
      text: 'My new bunny plush',
      likes: 150,
      comments: 30,
      shares: 8,
      avatarAsset: 'assets/images/miffy.jpg',
      imageAsset: 'assets/images/miffy.jpg',
    ),
    Post(
      authorName: 'Sam Cruz',
      date: 'December 2',
      text: 'Happy Monday, everyone',
      likes: 40,
      comments: 5,
      shares: 0,
      imageAsset: null,
    ),
    Post(
      authorName: 'Lia Reyes',
      date: 'December 1',
      text: 'Sunset at the beach',
      likes: 230,
      comments: 41,
      shares: 15,
      imageAsset: 'assets/images/post_image.png',
    ),
    Post(
      authorName: 'Mark Tan',
      date: 'November 30',
      text: 'Studying for finals',
      likes: 62,
      comments: 9,
      shares: 1,
      imageAsset: null,
    ),
    Post(
      authorName: 'Bea Santos',
      date: 'November 29',
      text: 'Coffee date today',
      likes: 120,
      comments: 18,
      shares: 3,
      imageAsset: 'assets/images/nessy.jpg',
    ),
    Post(
      authorName: 'Joel Diaz',
      date: 'November 28',
      text: 'Anyone up for games?',
      likes: 33,
      comments: 22,
      shares: 0,
      imageAsset: null,
    ),
    Post(
      authorName: 'Ana Lopez',
      date: 'November 27',
      text: 'New haircut!',
      likes: 175,
      comments: 27,
      shares: 4,
      imageAsset: null,
    ),
  ];

  // Tap Like to like, tap again to unlike.
  void _toggleLike(int index) {
    setState(() {
      final post = _posts[index];
      post.liked = !post.liked;
      post.likes += post.liked ? 1 : -1;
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
          liked: post.liked,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _toggleLike(index),
        );
      },
    );
  }
}
