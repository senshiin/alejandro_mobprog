import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

// One post: avatar, name, date, text, optional image, and like/comment/share.
// avatarAsset and imageAsset accept an asset path OR an https link.
// Empty/null avatar -> person icon. Empty/null image -> no image shown.

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    required this.onLike,
    this.comments = 0,
    this.shares = 0,
    this.liked = false,
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  final int likes;
  final int comments;
  final int shares;
  final bool liked;
  final String? avatarAsset;
  final String? imageAsset;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    final hasImage = imageAsset != null && imageAsset!.trim().isNotEmpty;

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar, name, and date.
            Row(
              children: [
                ClipOval(
                  child: smartImage(
                    avatarAsset,
                    width: 40.r,
                    height: 40.r,
                    fallback: Container(
                      width: 40.r,
                      height: 40.r,
                      color: AppColors.lightGrey,
                      alignment: Alignment.center,
                      child: const Icon(Icons.person, color: AppColors.grey),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(text: authorName, fontWeight: FontWeight.bold),
                    CustomText(text: date, fontSize: 13, color: AppColors.grey),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: text),
            SizedBox(height: 10.h),
            if (hasImage) PostImage(imageAsset: imageAsset!),
            SizedBox(height: 10.h),
            // Likes, comments, and shares count.
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$likes'),
                const Spacer(),
                CustomText(
                  text: '$comments Comments   $shares Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            Row(
              children: [
                ActionButton(
                  icon: liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: 'Like',
                  active: liked,
                  onTap: onLike,
                ),
                ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onTap: () {},
                ),
                ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The post image area. Works with asset paths and https links.
/// If the image is missing or fails to load, a grey placeholder shows.
class PostImage extends StatelessWidget {
  const PostImage({super.key, required this.imageAsset});

  final String imageAsset;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: smartImage(
        imageAsset,
        width: double.infinity,
        height: 200.h,
        fallback: Container(
          width: double.infinity,
          height: 200.h,
          color: AppColors.lightGrey,
          alignment: Alignment.center,
          child: const CustomText(text: 'Post image', color: AppColors.grey),
        ),
      ),
    );
  }
}

/// A reusable Like / Comment / Share button.
class ActionButton extends StatelessWidget {
  const ActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.facebookBlue : AppColors.grey;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6.r),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              SizedBox(width: 6.w),
              CustomText(
                text: label,
                color: color,
                fontWeight: active ? FontWeight.bold : FontWeight.normal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
