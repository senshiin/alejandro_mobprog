import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart';

class NotificationData {
  const NotificationData({
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl; // asset path, https link, or empty
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationData> _notifications = const [
    NotificationData(
      name: 'Nessy Mae',
      post: 'Photo',
      description: 'Merry Christmas pOoOo~',
      imageUrl: 'assets/images/nessy.jpg', // asset image
    ),
    NotificationData(
      name: 'Ethan',
      post: 'Status',
      description: 'Finished my project!',
      imageUrl: 'https://picsum.photos/id/1025/200/200', // network image
    ),
    NotificationData(
      name: 'Miffy',
      post: 'Photo',
      description: 'My new bunny plush',
      imageUrl: '', // empty -> fallback person icon
    ),
    NotificationData(
      name: 'Sam Cruz',
      post: 'Status',
      description: 'Happy Monday, everyone',
    ),
    NotificationData(
      name: 'Lia Reyes',
      post: 'Photo',
      description: 'Sunset at the beach',
    ),
    NotificationData(
      name: 'Mark Tan',
      post: 'Status',
      description: 'Studying for finals',
    ),
    NotificationData(
      name: 'Bea Santos',
      post: 'Photo',
      description: 'Coffee date today',
    ),
    NotificationData(
      name: 'Joel Diaz',
      post: 'Status',
      description: 'Anyone up for games?',
    ),
    NotificationData(
      name: 'Ana Lopez',
      post: 'Photo',
      description: 'New haircut!',
    ),
    NotificationData(
      name: 'Rico Perez',
      post: 'Status',
      description: 'Long day at work',
    ),
    NotificationData(
      name: 'Gina Cruz',
      post: 'Photo',
      description: 'Family dinner night',
    ),
    NotificationData(
      name: 'Paolo Uy',
      post: 'Status',
      description: 'Road trip this weekend',
    ),
    NotificationData(
      name: 'Tina Go',
      post: 'Photo',
      description: 'Baked cookies today',
    ),
    NotificationData(
      name: 'Dan Lim',
      post: 'Status',
      description: 'Got the job!',
    ),
    NotificationData(
      name: 'Kris Ong',
      post: 'Photo',
      description: 'Hiking with friends',
    ),
    NotificationData(
      name: 'Mia Chua',
      post: 'Status',
      description: 'Rainy day vibes',
    ),
    NotificationData(
      name: 'Luis Ramos',
      post: 'Photo',
      description: 'My cat is sleeping',
    ),
    NotificationData(
      name: 'Ivy Tiu',
      post: 'Status',
      description: 'Weekend plans?',
    ),
    NotificationData(
      name: 'Noel Sy',
      post: 'Photo',
      description: 'Birthday cake!',
    ),
    NotificationData(
      name: 'Joy Yap',
      post: 'Status',
      description: 'Holiday break at last',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item.name,
            post: 'Posted: ${item.post}',
            description: item.description,
            imageUrl: item.imageUrl,
            showMore: true,
          );
        },
      ),
    );
  }
}
