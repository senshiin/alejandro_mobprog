import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import 'newsfeed_screen.dart' show Post;

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  // Enhancement 3: wall posts, built with the Post model + PostCard.
  final List<Post> _wallPosts = [
    Post(
      authorName: profileName,
      date: 'December 7',
      text: 'Hello! This is my first wall post.', // TODO: your own text
      likes: 100,
      comments: 10,
      shares: 2,
      avatarAsset: profilePhoto,
    ),
    Post(
      authorName: profileName,
      date: 'December 8',
      text: 'Testing a network image in my post.',
      likes: 64,
      comments: 5,
      shares: 1,
      avatarAsset: profilePhoto,
      imageAsset: 'https://picsum.photos/id/237/600/400',
    ),
    Post(
      authorName: profileName,
      date: 'December 9',
      text: 'Testing a local asset image in my post.',
      likes: 80,
      comments: 8,
      shares: 3,
      avatarAsset: profilePhoto,
      imageAsset: 'assets/images/post_image.png',
    ),
  ];

  // Enhancement 5: photos for the GridView (assets, links, and one empty).
  final List<String> _photos = const [
    'assets/images/ethan.jpg',
    'assets/images/miffy.jpg',
    'assets/images/nessy.jpg',
    'assets/images/post_image.png',
    'https://picsum.photos/id/1025/400/400',
    'https://picsum.photos/id/1074/400/400',
    '', // empty -> fallback tile
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleLike(int index) {
    setState(() {
      final post = _wallPosts[index];
      post.liked = !post.liked;
      post.likes += post.liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _header(),
                SizedBox(height: 60.h),
                _nameAndButtons(),
                SizedBox(height: 10.h),
                TabBar(
                  controller: _tabController,
                  indicatorColor: AppColors.facebookBlue,
                  tabs: [
                    for (final t in ['Posts', 'About', 'Photos'])
                      Tab(
                        child: CustomText(
                          text: t,
                          fontSize: 15.sp,
                          color: AppColors.black,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: AppColors.background,
            child: _tabBody(),
          ),
        ],
      ),
    );
  }

  // Cover photo + profile photo with camera badge.
  Widget _header() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        smartImage(coverPhoto, width: double.infinity, height: 200.h),
        Positioned(
          bottom: -50,
          left: 20.w,
          child: Stack(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.white,
                ),
                child: ClipOval(
                  child: smartImage(
                    profilePhoto,
                    width: 100.r,
                    height: 100.r,
                    fallback: Container(
                      width: 100.r,
                      height: 100.r,
                      color: AppColors.lightGrey,
                      child: const Icon(Icons.person, color: AppColors.grey),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 6,
                right: 6,
                child: CircleAvatar(
                  radius: 15.r,
                  backgroundColor: AppColors.lightGrey,
                  child: Icon(
                    Icons.camera_alt,
                    size: 16.r,
                    color: AppColors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Name, followers/following, Follow + Message buttons.
  Widget _nameAndButtons() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: profileName,
            fontWeight: FontWeight.bold,
            fontSize: 20.sp,
            color: AppColors.black,
          ),
          SizedBox(height: 5.h),
          Row(
            children: [
              CustomText(
                text: profileFollowers,
                fontSize: 15.sp,
                color: AppColors.black,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(width: 5.w),
              CustomText(
                text: 'followers',
                fontSize: 15.sp,
                color: AppColors.grey,
              ),
              SizedBox(width: 5.w),
              Icon(Icons.circle, size: 5.sp, color: AppColors.grey),
              SizedBox(width: 5.w),
              CustomText(
                text: profileFollowing,
                fontSize: 15.sp,
                color: AppColors.black,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(width: 5.w),
              CustomText(
                text: 'following',
                fontSize: 15.sp,
                color: AppColors.grey,
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              CustomButton(buttonName: 'Follow', onPressed: () {}),
              SizedBox(width: 10.w),
              CustomButton(
                buttonName: 'Message',
                onPressed: () {},
                buttonType: 'outlined',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _tabBody() {
    switch (_tabController.index) {
      case 0:
        return _posts();
      case 1:
        return _about();
      default:
        return _photosGrid();
    }
  }

  // Enhancement 3: Posts tab.
  Widget _posts() {
    return Column(
      children: List.generate(_wallPosts.length, (i) {
        final post = _wallPosts[i];
        return PostCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments,
          shares: post.shares,
          liked: post.liked,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _toggleLike(i),
        );
      }),
    );
  }

  // Enhancement 4: About tab. TODO: change every text to facts about you.
  Widget _about() {
    return Container(
      color: AppColors.white,
      width: double.infinity,
      child: Column(
        children: [
          CustomInformation(
            name: 'Studies',
            post: 'BS Information Technology',
            description: 'National University',
            icon: Icon(Icons.school, size: 50.sp),
          ),
          CustomInformation(
            name: 'Lives in',
            post: 'Manila',
            description: 'Philippines',
            icon: Icon(Icons.home, size: 50.sp),
          ),
          CustomInformation(
            name: 'Hobbies',
            post: 'Coding and music',
            description: 'Mobile and web development',
            icon: Icon(Icons.favorite, size: 50.sp),
          ),
        ],
      ),
    );
  }

  // Enhancement 5: Photos tab with GridView.
  Widget _photosGrid() {
    return GridView.count(
      primary: false,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: _photos
          .map(
            (p) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: smartImage(p),
            ),
          )
          .toList(),
    );
  }
}
