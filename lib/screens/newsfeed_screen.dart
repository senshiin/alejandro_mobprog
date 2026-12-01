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
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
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
    ),
    Post(
      authorName: "Nessy Mae", // TODO: replace with classmate's name
      date: 'December 2',
      text: 'Merry Christmas pOoOo~',
      likes: 200,
      avatarAsset: 'assets/images/miffy.jpg',
      imageAsset: 'assets/images/nessy.jpg',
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
          liked: post.liked,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _toggleLike(index),
        );
      },
    );
  }
}
